/// A product row from the `products` table.
class Product {
  const Product({
    required this.id,
    required this.slug,
    required this.name,
    required this.categoryId,
    this.description = '',
    this.packSize = '',
    this.price,
    this.compareAtPrice,
    this.stock,
    this.manufacturer,
    this.imageUrl,
    this.isFeatured = false,
    this.sortOrder = 0,
  });

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      slug: (map['slug'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      categoryId: (map['category_id'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      packSize: (map['pack_size'] as String?) ?? '',
      price: _asInt(map['price']),
      compareAtPrice: _asInt(map['compare_at_price']),
      stock: _asInt(map['stock']),
      manufacturer: _blankToNull(map['manufacturer'] as String?),
      imageUrl: _blankToNull(map['image_url'] as String?),
      isFeatured: (map['is_featured'] as bool?) ?? false,
      sortOrder: _asInt(map['sort_order']) ?? 0,
    );
  }

  final String id;
  final String slug;
  final String name;
  final String categoryId;
  final String description;
  final String packSize;

  /// Price in PKR. `null` means "price on request" — cannot be ordered.
  final int? price;

  /// Previous price; when higher than [price] the product shows a discount.
  final int? compareAtPrice;

  /// Units in stock. `null` means stock is not tracked.
  final int? stock;
  final String? manufacturer;
  final String? imageUrl;
  final bool isFeatured;
  final int sortOrder;

  bool get hasPrice => price != null;
  bool get isOutOfStock => stock != null && stock! <= 0;
  bool get isPurchasable => hasPrice && !isOutOfStock;
  bool get isLowStock => stock != null && stock! > 0 && stock! <= 5;

  /// Highest quantity a customer may put in the bag.
  int get maxOrderQuantity {
    const hardLimit = 99;
    if (stock == null) return hardLimit;
    return stock! < hardLimit ? stock! : hardLimit;
  }

  bool get hasDiscount =>
      price != null && compareAtPrice != null && compareAtPrice! > price!;

  int get discountPercent => hasDiscount
      ? (((compareAtPrice! - price!) / compareAtPrice!) * 100).round()
      : 0;

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

int? _asInt(Object? value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.round();
  return int.tryParse(value.toString());
}

String? _blankToNull(String? value) =>
    value == null || value.trim().isEmpty ? null : value.trim();
