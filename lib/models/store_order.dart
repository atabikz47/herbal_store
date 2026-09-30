import 'product.dart';

enum PaymentMethod {
  cashOnDelivery('Cash on delivery'),
  payOnDelivery('Pay on delivery');

  const PaymentMethod(this.label);

  final String label;
}

enum OrderStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  preparing('Preparing'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const OrderStatus(this.label);

  final String label;

  List<OrderStatus> get allowedNextStatuses => switch (this) {
    OrderStatus.pending => [OrderStatus.confirmed, OrderStatus.cancelled],
    OrderStatus.confirmed => [OrderStatus.preparing, OrderStatus.cancelled],
    OrderStatus.preparing => [OrderStatus.shipped, OrderStatus.cancelled],
    OrderStatus.shipped => [OrderStatus.delivered],
    OrderStatus.delivered || OrderStatus.cancelled => const [],
  };
}

class OrderItem {
  const OrderItem({
    required this.productId,
    required this.productName,
    required this.unitPriceRupees,
    required this.quantity,
  }) : assert(quantity > 0),
       assert(unitPriceRupees >= 0);

  factory OrderItem.fromProduct(Product product, int quantity) {
    final priceRupees = product.priceRupees;
    if (priceRupees == null) {
      throw StateError('Cannot order a product without a verified price.');
    }

    return OrderItem(
      productId: product.id,
      productName: product.name,
      unitPriceRupees: priceRupees,
      quantity: quantity,
    );
  }

  final String productId;
  final String productName;
  final int unitPriceRupees;
  final int quantity;

  int get totalRupees => unitPriceRupees * quantity;
}

class StoreOrder {
  StoreOrder({
    required this.number,
    required this.customerName,
    required this.phone,
    required this.address,
    required List<OrderItem> items,
    required this.paymentMethod,
    this.status = OrderStatus.pending,
  }) : items = List.unmodifiable(items);

  final String number;
  final String customerName;
  final String phone;
  final String address;
  final List<OrderItem> items;
  final PaymentMethod paymentMethod;
  final OrderStatus status;

  int get totalRupees =>
      items.fold(0, (total, item) => total + item.totalRupees);

  StoreOrder withStatus(OrderStatus nextStatus) {
    if (!status.allowedNextStatuses.contains(nextStatus)) {
      throw StateError(
        'Cannot change order from ${status.label} to ${nextStatus.label}.',
      );
    }

    return StoreOrder(
      number: number,
      customerName: customerName,
      phone: phone,
      address: address,
      items: items,
      paymentMethod: paymentMethod,
      status: nextStatus,
    );
  }
}
