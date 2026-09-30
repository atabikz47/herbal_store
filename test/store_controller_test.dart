import 'package:flutter_test/flutter_test.dart';
import 'package:herbal_store/models/product.dart';
import 'package:herbal_store/models/store_order.dart';
import 'package:herbal_store/services/store_controller.dart';

void main() {
  late StoreController controller;

  setUp(() {
    controller = StoreController(clock: () => DateTime.utc(2026, 9, 30));
  });

  tearDown(() => controller.dispose());

  test('catalogue uses stable IDs and typed prices', () {
    final saffron = controller.productById('safron-zafran');

    expect(controller.products, hasLength(87));
    expect(saffron.displayPrice, 'Rs 1500/gm');
    expect(
      controller.productById('phool-makhana').displayPrice,
      'Rs 1500/250gm',
    );
    expect(controller.productById('chia-seeds').displayPrice, 'Rs 800/250gm');
    expect(
      controller.productById('hibiscus-flower-tea').displayPrice,
      'Rs 200/50gm',
    );
    expect(
      controller.productById('lavender-flower-ustakhadoos').displayPrice,
      'Rs 200/50gm',
    );
    expect(
      controller.productsFor(ProductCategory.herbs, ' aAmLa '),
      hasLength(1),
    );
    expect(
      controller.productsFor(ProductCategory.herbs, 'tulsi'),
      contains(controller.productById('tulsi-tea-blend')),
    );
    expect(controller.productsFor(ProductCategory.stomachCare, '').length, 17);
    expect(
      controller.productById('stomach-pachnol-100').detail,
      'Pachnol • 100 pills',
    );
    expect(
      controller.productById('stomach-pachnol-100').displayPrice,
      'Price pending verification',
    );
  });

  test('rejects unknown products and caps cart quantities', () {
    expect(() => controller.addToCart('missing-product'), throwsArgumentError);
    expect(() => controller.addToCart('stomach-pachnol-100'), throwsStateError);

    for (
      var index = 0;
      index < StoreController.maxQuantityPerProduct;
      index++
    ) {
      controller.addToCart('ispagol-boosi');
    }

    expect(controller.cartCount, StoreController.maxQuantityPerProduct);
    expect(() => controller.addToCart('ispagol-boosi'), throwsStateError);
  });

  test('checkout validates details and leaves cart unchanged on failure', () {
    controller.addToCart('ispagol-boosi');

    expect(
      () => controller.placeOrder(
        customerName: 'Sam Customer',
        phone: 'not-a-phone',
        address: '12 Garden Road',
        paymentMethod: PaymentMethod.cashOnDelivery,
      ),
      throwsArgumentError,
    );
    expect(controller.cartCount, 1);
    expect(controller.orders, isEmpty);
  });

  test(
    'order snapshots prices, clears cart, and enforces status transitions',
    () {
      controller
        ..addToCart('ispagol-boosi')
        ..addToCart('ispagol-boosi');

      final order = controller.placeOrder(
        customerName: '  Sam Customer  ',
        phone: ' 03001234567 ',
        address: ' 12 Garden Road ',
        paymentMethod: PaymentMethod.cashOnDelivery,
      );

      expect(order.customerName, 'Sam Customer');
      expect(order.phone, '03001234567');
      expect(order.items.single.productName, 'Ispagol Boosi');
      expect(order.items.single.quantity, 2);
      expect(order.totalRupees, 1200);
      expect(controller.cartCount, 0);
      expect(() => order.items.clear(), throwsUnsupportedError);

      controller.updateOrderStatus(order.number, OrderStatus.confirmed);
      expect(controller.latestOrder?.status, OrderStatus.confirmed);
      expect(
        () => controller.updateOrderStatus(order.number, OrderStatus.pending),
        throwsStateError,
      );
    },
  );
}
