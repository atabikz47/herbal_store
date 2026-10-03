import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';
import '../services/store_api.dart';
import 'catalog_controller.dart';

/// Saves the bag on the device so it survives app restarts.
abstract class CartStorage {
  Future<Map<String, int>> load();
  Future<void> save(Map<String, int> quantities);
}

class SharedPrefsCartStorage implements CartStorage {
  static const _key = 'herbify_cart_v2';

  @override
  Future<Map<String, int>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      return {
        for (final entry in decoded.entries)
          if (entry.key is String && entry.value is int && entry.value > 0)
            entry.key as String: entry.value as int,
      };
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> save(Map<String, int> quantities) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(quantities));
  }
}

class MemoryCartStorage implements CartStorage {
  Map<String, int> saved = {};

  @override
  Future<Map<String, int>> load() async => Map.of(saved);

  @override
  Future<void> save(Map<String, int> quantities) async {
    saved = Map.of(quantities);
  }
}

class CartLine {
  const CartLine({
    required this.productId,
    required this.quantity,
    this.product,
  });

  final String productId;
  final int quantity;

  /// `null` when the product was removed from the store.
  final Product? product;

  bool get isAvailable => product != null && product!.isPurchasable;
  int get lineTotal => isAvailable ? product!.price! * quantity : 0;

  String get unavailableReason {
    if (product == null) return 'No longer available';
    if (!product!.hasPrice) return 'Price not set yet';
    if (product!.isOutOfStock) return 'Out of stock';
    return '';
  }
}

/// The shopping bag. Prices always come from the latest catalogue, and the
/// server recalculates them again at checkout.
class CartController extends ChangeNotifier {
  CartController(this._catalog, {CartStorage? storage})
    : _storage = storage ?? SharedPrefsCartStorage() {
    _catalog.addListener(_onCatalogChanged);
    _restore();
  }

  final CatalogController _catalog;
  final CartStorage _storage;
  final Map<String, int> _quantities = {};

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  bool get isEmpty => _quantities.isEmpty;

  int get itemCount => _quantities.values.fold(0, (sum, qty) => sum + qty);

  List<CartLine> get lines => [
    for (final entry in _quantities.entries)
      CartLine(
        productId: entry.key,
        quantity: entry.value,
        product: _catalog.productById(entry.key),
      ),
  ];

  List<CartLine> get availableLines =>
      lines.where((line) => line.isAvailable).toList();

  bool get hasUnavailableItems =>
      _catalog.hasLoaded && lines.any((line) => !line.isAvailable);

  int get subtotal =>
      availableLines.fold(0, (sum, line) => sum + line.lineTotal);

  int get deliveryFee => _catalog.settings.deliveryFeeFor(subtotal);

  int get total => subtotal + deliveryFee;

  /// How much more to spend for free delivery, or null if not applicable.
  int? get amountToFreeDelivery {
    final threshold = _catalog.settings.freeDeliveryThreshold;
    if (threshold == null || subtotal <= 0 || subtotal >= threshold) {
      return null;
    }
    return threshold - subtotal;
  }

  /// Adds [quantity] units. Returns an error message, or null on success.
  String? add(Product product, {int quantity = 1}) {
    if (!product.hasPrice) return '${product.name} does not have a price yet.';
    if (product.isOutOfStock) return '${product.name} is out of stock.';
    final current = quantityOf(product.id);
    final max = product.maxOrderQuantity;
    if (current >= max) {
      return product.stock != null && max == product.stock
          ? 'Only ${product.stock} available.'
          : 'Maximum quantity reached.';
    }
    final next = (current + quantity).clamp(1, max);
    _quantities[product.id] = next;
    _changed();
    return next < current + quantity ? 'Only $max available.' : null;
  }

  void setQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      remove(productId);
      return;
    }
    final product = _catalog.productById(productId);
    final max = product?.maxOrderQuantity ?? 99;
    _quantities[productId] = quantity.clamp(1, max < 1 ? 1 : max);
    _changed();
  }

  void remove(String productId) {
    if (_quantities.remove(productId) != null) _changed();
  }

  void removeUnavailable() {
    final before = _quantities.length;
    _quantities.removeWhere((id, _) {
      final product = _catalog.productById(id);
      return product == null || !product.isPurchasable;
    });
    if (_quantities.length != before) _changed();
  }

  void clear() {
    if (_quantities.isEmpty) return;
    _quantities.clear();
    _changed();
  }

  List<CheckoutLine> toCheckoutLines() => [
    for (final line in availableLines)
      CheckoutLine(productId: line.productId, quantity: line.quantity),
  ];

  Future<void> _restore() async {
    final saved = await _storage.load();
    if (saved.isEmpty) return;
    for (final entry in saved.entries) {
      _quantities.putIfAbsent(entry.key, () => entry.value.clamp(1, 99));
    }
    notifyListeners();
  }

  void _onCatalogChanged() {
    if (!_catalog.hasLoaded) {
      notifyListeners();
      return;
    }
    // Keep quantities within the latest stock levels.
    var adjusted = false;
    for (final id in _quantities.keys.toList()) {
      final product = _catalog.productById(id);
      if (product == null || product.isOutOfStock) continue;
      final max = product.maxOrderQuantity;
      if (_quantities[id]! > max) {
        _quantities[id] = max;
        adjusted = true;
      }
    }
    if (adjusted) {
      _changed();
    } else {
      notifyListeners();
    }
  }

  void _changed() {
    notifyListeners();
    _storage.save(Map.of(_quantities));
  }

  @override
  void dispose() {
    _catalog.removeListener(_onCatalogChanged);
    super.dispose();
  }
}
