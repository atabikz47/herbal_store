import 'package:flutter/foundation.dart' as foundation;

import '../models/category.dart';
import '../models/product.dart';
import '../models/store_settings.dart';
import '../services/demo_store_api.dart';
import '../services/store_api.dart';
import '../utils/format.dart';

enum ProductSort {
  featured('Recommended'),
  priceLowHigh('Price: low to high'),
  priceHighLow('Price: high to low'),
  name('Name: A to Z');

  const ProductSort(this.label);
  final String label;
}

/// Loads categories, products and store settings from the database.
class CatalogController extends foundation.ChangeNotifier {
  CatalogController(StoreApi api) : _api = api;

  StoreApi _api;

  List<Category> _categories = const [];
  List<Product> _products = const [];
  Map<String, Product> _productsById = const {};
  StoreSettings _settings = const StoreSettings();
  bool _isLoading = false;
  bool _hasLoaded = false;
  String? _error;

  List<Category> get categories => _categories;
  List<Product> get products => _products;
  StoreSettings get settings => _settings;
  bool get isLoading => _isLoading;
  bool get hasLoaded => _hasLoaded;
  String? get error => _error;

  Future<void> _loadFromApi(StoreApi api) async {
    final results = await Future.wait<Object>([
      api.fetchCategories(),
      api.fetchProducts(),
      api.fetchSettings(),
    ]);
    _categories = results[0] as List<Category>;
    _products = results[1] as List<Product>;
    _settings = results[2] as StoreSettings;
    _productsById = {for (final product in _products) product.id: product};
    _hasLoaded = true;
  }

  Future<void> load() async {
    if (_isLoading) return;
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _loadFromApi(_api);
    } on StoreException catch (error) {
      if (_api is! DemoStoreApi && error.message.contains('No internet connection')) {
        _api = DemoStoreApi();
        try {
          await _loadFromApi(_api);
          _error = null;
          return;
        } on StoreException catch (fallbackError) {
          _error = fallbackError.message;
        }
      } else {
        _error = error.message;
      }
    } catch (_) {
      _error = 'Could not load the store. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------------------------------------------------------- categories

  List<Category> get topLevelCategories =>
      _categories.where((category) => category.isTopLevel).toList();

  List<Category> childrenOf(String categoryId) => _categories
      .where((category) => category.parentId == categoryId)
      .toList();

  Category? categoryById(String? id) {
    if (id == null) return null;
    for (final category in _categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  /// The top-level category a (sub-)category belongs to.
  Category? rootOf(String? categoryId) {
    var current = categoryById(categoryId);
    final visited = <String>{};
    while (current != null &&
        current.parentId != null &&
        visited.add(current.id)) {
      final parent = categoryById(current.parentId);
      if (parent == null) break;
      current = parent;
    }
    return current;
  }

  Set<String> _withDescendants(String categoryId) {
    final ids = <String>{categoryId};
    var added = true;
    while (added) {
      added = false;
      for (final category in _categories) {
        if (category.parentId != null &&
            ids.contains(category.parentId) &&
            ids.add(category.id)) {
          added = true;
        }
      }
    }
    return ids;
  }

  int productCountIn(String categoryId) {
    final ids = _withDescendants(categoryId);
    return _products.where((product) => ids.contains(product.categoryId)).length;
  }

  // ------------------------------------------------------------ products

  Product? productById(String id) => _productsById[id];

  List<Product> get featuredProducts {
    final featured = _products.where((product) => product.isFeatured).toList();
    return featured.isNotEmpty
        ? featured
        : _products.where((product) => product.isPurchasable).take(8).toList();
  }

  List<Product> get onSaleProducts =>
      _products.where((product) => product.hasDiscount).toList();

  /// Products filtered by category (including sub-categories) and a search
  /// query, then sorted.
  List<Product> browse({
    String? categoryId,
    String query = '',
    ProductSort sort = ProductSort.featured,
  }) {
    final categoryIds = categoryId == null ? null : _withDescendants(categoryId);
    final normalizedQuery = normalizeForSearch(query);
    final results = _products.where((product) {
      if (categoryIds != null && !categoryIds.contains(product.categoryId)) {
        return false;
      }
      if (normalizedQuery.isEmpty) return true;
      final haystack = normalizeForSearch(
        '${product.name} ${product.packSize} ${product.description} '
        '${product.manufacturer ?? ''} '
        '${categoryById(product.categoryId)?.name ?? ''}',
      );
      return normalizedQuery
          .split(' ')
          .every((word) => haystack.contains(word));
    }).toList();

    int priceOrMax(Product product) => product.price ?? 1 << 31;

    switch (sort) {
      case ProductSort.featured:
        results.sort((a, b) {
          if (a.isFeatured != b.isFeatured) return a.isFeatured ? -1 : 1;
          if (a.isPurchasable != b.isPurchasable) {
            return a.isPurchasable ? -1 : 1;
          }
          return a.sortOrder.compareTo(b.sortOrder);
        });
      case ProductSort.priceLowHigh:
        results.sort((a, b) => priceOrMax(a).compareTo(priceOrMax(b)));
      case ProductSort.priceHighLow:
        results.sort((a, b) {
          if (a.price == null && b.price == null) return 0;
          if (a.price == null) return 1;
          if (b.price == null) return -1;
          return b.price!.compareTo(a.price!);
        });
      case ProductSort.name:
        results.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
    }
    return results;
  }
}
