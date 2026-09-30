import 'package:flutter/foundation.dart';

import '../data/product_catalog.dart';
import '../models/product.dart';
import '../models/store_order.dart';

class StoreController extends ChangeNotifier {
  StoreController({List<Product>? products, DateTime Function()? clock})
    : products = List.unmodifiable(products ?? productCatalog),
      _clock = clock ?? DateTime.now {
    final productIds = this.products.map((product) => product.id).toSet();
    if (productIds.length != this.products.length) {
      throw ArgumentError('Product IDs must be unique.');
    }
  }

  static const maxQuantityPerProduct = 99;

  final List<Product> products;
  final DateTime Function() _clock;
  final Map<String, int> _cart = {};
  final Set<String> _favorites = {};
  final List<StoreOrder> _orders = [];
  int _orderSequence = 0;

  Map<String, int> get cart => Map.unmodifiable(_cart);
  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<StoreOrder> get orders => List.unmodifiable(_orders);
  StoreOrder? get latestOrder => _orders.firstOrNull;

  int get cartCount =>
      _cart.values.fold(0, (total, quantity) => total + quantity);

  int get cartTotalRupees => _cart.entries.fold(
    0,
    (total, entry) => total + productById(entry.key).priceRupees! * entry.value,
  );

  Product productById(String id) => products.firstWhere(
    (product) => product.id == id,
    orElse: () => throw ArgumentError.value(id, 'id', 'Unknown product.'),
  );

  List<Product> productsFor(ProductCategory category, String query) {
    final normalizedQuery = query.trim().toLowerCase();
    return products
        .where((product) {
          final matchesCategory =
              normalizedQuery.isNotEmpty || product.category == category;
          final searchableText =
              '${product.name} ${product.detail} ${product.category.label}'
                  .toLowerCase();
          return matchesCategory &&
              (normalizedQuery.isEmpty ||
                  searchableText.contains(normalizedQuery));
        })
        .toList(growable: false);
  }

  void addToCart(String productId) {
    final product = productById(productId);
    if (!product.isPurchasable) {
      throw StateError(
        'This product cannot be ordered until its price is verified.',
      );
    }
    final quantity = _cart[productId] ?? 0;
    if (quantity >= maxQuantityPerProduct) {
      throw StateError('Maximum quantity reached for this product.');
    }
    _cart[productId] = quantity + 1;
    notifyListeners();
  }

  void changeQuantity(String productId, int delta) {
    if (delta != -1 && delta != 1) {
      throw ArgumentError.value(delta, 'delta', 'Must be -1 or 1.');
    }
    final quantity = _cart[productId];
    if (quantity == null) return;

    final nextQuantity = quantity + delta;
    if (nextQuantity <= 0) {
      _cart.remove(productId);
    } else {
      _cart[productId] = nextQuantity;
    }
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    productById(productId);
    if (!_favorites.add(productId)) _favorites.remove(productId);
    notifyListeners();
  }

  StoreOrder placeOrder({
    required String customerName,
    required String phone,
    required String address,
    required PaymentMethod paymentMethod,
  }) {
    final normalizedName = customerName.trim();
    final normalizedPhone = phone.trim();
    final normalizedAddress = address.trim();
    if (normalizedName.length < 2 || normalizedName.length > 100) {
      throw ArgumentError.value(
        customerName,
        'customerName',
        'Enter a name between 2 and 100 characters.',
      );
    }
    if (!RegExp(r'^[0-9+()\-\s]{7,20}$').hasMatch(normalizedPhone)) {
      throw ArgumentError.value(phone, 'phone', 'Enter a valid phone number.');
    }
    if (normalizedAddress.length < 8 || normalizedAddress.length > 300) {
      throw ArgumentError.value(
        address,
        'address',
        'Enter an address between 8 and 300 characters.',
      );
    }
    if (_cart.isEmpty) throw StateError('Cannot place an empty order.');

    final items = [
      for (final entry in _cart.entries)
        OrderItem.fromProduct(productById(entry.key), entry.value),
    ];
    final timestamp = _clock().toUtc().microsecondsSinceEpoch;
    final order = StoreOrder(
      number: 'HF-$timestamp-${_orderSequence++}',
      customerName: normalizedName,
      phone: normalizedPhone,
      address: normalizedAddress,
      items: items,
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, order);
    _cart.clear();
    notifyListeners();
    return order;
  }

  void updateOrderStatus(String orderNumber, OrderStatus nextStatus) {
    final index = _orders.indexWhere((order) => order.number == orderNumber);
    if (index == -1) throw ArgumentError.value(orderNumber, 'orderNumber');
    _orders[index] = _orders[index].withStatus(nextStatus);
    notifyListeners();
  }
}
