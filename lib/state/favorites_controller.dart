import 'package:flutter/foundation.dart';

import '../services/store_api.dart';
import 'session_controller.dart';

/// The signed-in user's saved products, stored in the `favorites` table.
class FavoritesController extends ChangeNotifier {
  FavoritesController(this._api, this._session) {
    _session.addListener(_onSessionChanged);
    _onSessionChanged();
  }

  final StoreApi _api;
  final SessionController _session;

  Set<String> _ids = {};
  String? _loadedFor;

  Set<String> get ids => Set.unmodifiable(_ids);
  bool contains(String productId) => _ids.contains(productId);

  void _onSessionChanged() {
    final userId = _session.userId;
    if (userId == _loadedFor) return;
    _loadedFor = userId;
    _ids = {};
    notifyListeners();
    if (userId != null) load();
  }

  Future<void> load() async {
    final userId = _session.userId;
    if (userId == null) return;
    try {
      final ids = await _api.fetchFavoriteIds(userId);
      if (_session.userId == userId) {
        _ids = ids;
        notifyListeners();
      }
    } on StoreException {
      // Favourites are non-critical; keep whatever we have.
    }
  }

  /// Optimistically toggles a favourite. Returns an error message or null.
  Future<String?> toggle(String productId) async {
    final userId = _session.userId;
    if (userId == null) return 'Please sign in to save favourites.';
    final adding = !_ids.contains(productId);
    adding ? _ids.add(productId) : _ids.remove(productId);
    notifyListeners();
    try {
      if (adding) {
        await _api.addFavorite(userId, productId);
      } else {
        await _api.removeFavorite(userId, productId);
      }
      return null;
    } on StoreException catch (error) {
      adding ? _ids.remove(productId) : _ids.add(productId);
      notifyListeners();
      return error.message;
    }
  }

  @override
  void dispose() {
    _session.removeListener(_onSessionChanged);
    super.dispose();
  }
}
