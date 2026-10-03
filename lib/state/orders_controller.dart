import 'package:flutter/foundation.dart';

import '../models/store_order.dart';
import '../services/store_api.dart';
import 'session_controller.dart';

/// The signed-in customer's own orders.
class OrdersController extends ChangeNotifier {
  OrdersController(this._api, this._session) {
    _session.addListener(_onSessionChanged);
    _onSessionChanged();
  }

  final StoreApi _api;
  final SessionController _session;

  List<StoreOrder> _orders = const [];
  bool _isLoading = false;
  String? _error;
  String? _loadedFor;

  List<StoreOrder> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<StoreOrder> get activeOrders =>
      _orders.where((order) => order.status.isActive).toList();

  StoreOrder? orderById(String id) {
    for (final order in _orders) {
      if (order.id == id) return order;
    }
    return null;
  }

  void _onSessionChanged() {
    final userId = _session.userId;
    if (userId == _loadedFor) return;
    _loadedFor = userId;
    _orders = const [];
    _error = null;
    notifyListeners();
    if (userId != null) load();
  }

  Future<void> load() async {
    final userId = _session.userId;
    if (userId == null) return;
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final orders = await _api.fetchMyOrders(userId);
      if (_session.userId == userId) _orders = orders;
    } on StoreException catch (error) {
      _error = error.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Places an order. Throws [StoreException] with a readable message.
  Future<StoreOrder> place({
    required List<CheckoutLine> lines,
    required CheckoutDetails details,
  }) async {
    if (_session.userId == null) {
      throw const StoreException('Please sign in to place an order.');
    }
    if (lines.isEmpty) throw const StoreException('Your bag is empty.');
    final order = await _api.placeOrder(lines: lines, details: details);
    _orders = [order, ..._orders.where((existing) => existing.id != order.id)];
    notifyListeners();
    return order;
  }

  /// Cancels a pending order. Throws [StoreException] on failure.
  Future<void> cancel(String orderId) async {
    await _api.cancelOrder(orderId);
    await load();
  }

  @override
  void dispose() {
    _session.removeListener(_onSessionChanged);
    super.dispose();
  }
}
