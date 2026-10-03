/// A row from the `categories` table. Categories with a [parentId] are
/// sub-categories (for example "Stomach Care" inside "Medicines").
class Category {
  const Category({
    required this.id,
    required this.name,
    this.parentId,
    this.sortOrder = 0,
  });

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: (map['name'] as String?) ?? '',
      parentId: map['parent_id'] as String?,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String name;
  final String? parentId;
  final int sortOrder;

  bool get isTopLevel => parentId == null;

  @override
  bool operator ==(Object other) => other is Category && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
