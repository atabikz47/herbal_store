enum OrderStatus {
  pending('pending', 'Pending'),
  confirmed('confirmed', 'Confirmed'),
  preparing('preparing', 'Preparing'),
  shipped('shipped', 'On the way'),
  delivered('delivered', 'Delivered'),
  cancelled('cancelled', 'Cancelled');

  const OrderStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static OrderStatus fromDb(String? value) => OrderStatus.values.firstWhere(
    (status) => status.dbValue == value,
    orElse: () => OrderStatus.pending,
  );

  /// Statuses shown on the progress tracker, in order.
  static const progressSteps = [
    OrderStatus.pending,
    OrderStatus.confirmed,
    OrderStatus.preparing,
    OrderStatus.shipped,
    OrderStatus.delivered,
  ];

  bool get isActive =>
      this != OrderStatus.delivered && this != OrderStatus.cancelled;

  bool get canCustomerCancel => this == OrderStatus.pending;
}

class OrderItem {
  const OrderItem({
    required this.productName,
    required this.unitPrice,
    required this.quantity,
    required this.lineTotal,
    this.productId,
    this.packSize = '',
  });

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      productId: map['product_id'] as String?,
      productName: (map['product_name'] as String?) ?? '',
      packSize: (map['pack_size'] as String?) ?? '',
      unitPrice: (map['unit_price'] as num?)?.toInt() ?? 0,
      quantity: (map['quantity'] as num?)?.toInt() ?? 0,
      lineTotal: (map['line_total'] as num?)?.toInt() ?? 0,
    );
  }

  final String? productId;
  final String productName;
  final String packSize;
  final int unitPrice;
  final int quantity;
  final int lineTotal;
}

class StoreOrder {
  const StoreOrder({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.createdAt,
    this.city = '',
    this.notes = '',
    this.items = const [],
  });

  factory StoreOrder.fromMap(Map<String, dynamic> map) {
    final rawItems = map['order_items'];
    return StoreOrder(
      id: map['id'] as String,
      orderNumber: (map['order_number'] as String?) ?? '',
      status: OrderStatus.fromDb(map['status'] as String?),
      customerName: (map['customer_name'] as String?) ?? '',
      phone: (map['phone'] as String?) ?? '',
      address: (map['address'] as String?) ?? '',
      city: (map['city'] as String?) ?? '',
      notes: (map['notes'] as String?) ?? '',
      subtotal: (map['subtotal'] as num?)?.toInt() ?? 0,
      deliveryFee: (map['delivery_fee'] as num?)?.toInt() ?? 0,
      total: (map['total'] as num?)?.toInt() ?? 0,
      createdAt:
          DateTime.tryParse((map['created_at'] as String?) ?? '')?.toLocal() ??
          DateTime.now(),
      items: rawItems is List
          ? rawItems
                .whereType<Map<String, dynamic>>()
                .map(OrderItem.fromMap)
                .toList(growable: false)
          : const [],
    );
  }

  final String id;
  final String orderNumber;
  final OrderStatus status;
  final String customerName;
  final String phone;
  final String address;
  final String city;
  final String notes;
  final int subtotal;
  final int deliveryFee;
  final int total;
  final DateTime createdAt;
  final List<OrderItem> items;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
}
