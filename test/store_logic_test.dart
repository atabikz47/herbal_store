import 'package:flutter_test/flutter_test.dart';
import 'package:herbal_store/models/product.dart';
import 'package:herbal_store/models/store_order.dart';
import 'package:herbal_store/models/store_settings.dart';
import 'package:herbal_store/state/cart_controller.dart';
import 'package:herbal_store/state/catalog_controller.dart';
import 'package:herbal_store/state/orders_controller.dart';
import 'package:herbal_store/state/session_controller.dart';
import 'package:herbal_store/services/demo_store_api.dart';
import 'package:herbal_store/services/store_api.dart';
import 'package:herbal_store/utils/format.dart';

import 'fake_store_api.dart';

void main() {
  late FakeStoreApi api;
  late CatalogController catalog;
  late CartController cart;
  late MemoryCartStorage storage;

  setUp(() async {
    api = FakeStoreApi();
    catalog = CatalogController(api);
    await catalog.load();
    storage = MemoryCartStorage();
    cart = CartController(catalog, storage: storage);
  });

  tearDown(() {
    cart.dispose();
    catalog.dispose();
    api.dispose();
  });

  group('formatting', () {
    test('formats rupees with thousands separators', () {
      expect(formatRupees(0), 'Rs 0');
      expect(formatRupees(800), 'Rs 800');
      expect(formatRupees(1500), 'Rs 1,500');
      expect(formatRupees(1234567), 'Rs 1,234,567');
    });

    test('formats dates in 12-hour time', () {
      expect(formatDateTime(DateTime(2026, 10, 2, 14, 5)), '2 Oct 2026, 2:05 PM');
      expect(formatDateTime(DateTime(2026, 1, 9, 0, 30)), '9 Jan 2026, 12:30 AM');
    });
  });

  group('models', () {
    test('product parses database rows', () {
      final product = Product.fromMap({
        'id': 'abc',
        'slug': 'honey',
        'name': 'Honey',
        'category_id': 'premium-products',
        'price': 1000,
        'compare_at_price': 1250,
        'stock': null,
        'manufacturer': '  ',
        'image_url': '',
        'is_featured': true,
      });
      expect(product.price, 1000);
      expect(product.discountPercent, 20);
      expect(product.manufacturer, isNull);
      expect(product.imageUrl, isNull);
      expect(product.isPurchasable, isTrue);
      expect(product.maxOrderQuantity, 99);
    });

    test('order parses nested items', () {
      final order = StoreOrder.fromMap({
        'id': 'o1',
        'order_number': 'HF-1001',
        'status': 'shipped',
        'customer_name': 'Ali',
        'phone': '0300',
        'address': 'Street 1',
        'subtotal': 1600,
        'delivery_fee': 200,
        'total': 1800,
        'created_at': '2026-10-01T10:00:00Z',
        'order_items': [
          {'product_name': 'Chia', 'unit_price': 800, 'quantity': 2, 'line_total': 1600},
        ],
      });
      expect(order.status, OrderStatus.shipped);
      expect(order.itemCount, 2);
      expect(order.status.canCustomerCancel, isFalse);
    });

    test('delivery fee mirrors the database rule', () {
      const settings = StoreSettings(deliveryFee: 200, freeDeliveryThreshold: 3000);
      expect(settings.deliveryFeeFor(0), 0);
      expect(settings.deliveryFeeFor(2999), 200);
      expect(settings.deliveryFeeFor(3000), 0);
      expect(const StoreSettings(deliveryFee: 150).deliveryFeeFor(99999), 150);
    });
  });

  group('catalogue', () {
    test('loads products from the API (no hard-coded data)', () {
      expect(catalog.hasLoaded, isTrue);
      expect(catalog.products, hasLength(testProducts.length));
      expect(catalog.topLevelCategories.map((c) => c.id), [
        'herbs',
        'premium-products',
        'medicines',
      ]);
    });

    test('a parent category includes its sub-categories', () {
      final medicines = catalog.browse(categoryId: 'medicines');
      expect(medicines.map((p) => p.id), ['p-jalinus']);
      expect(catalog.productCountIn('medicines'), 1);
      expect(catalog.rootOf('stomach-care')?.id, 'medicines');
    });

    test('search is case-insensitive and matches every word', () {
      expect(catalog.browse(query: '  aAmLa ').map((p) => p.id), ['p-aamla']);
      expect(catalog.browse(query: 'ajmal jalinus').map((p) => p.id), ['p-jalinus']);
      expect(catalog.browse(query: 'stomach').map((p) => p.id), ['p-jalinus']);
      expect(catalog.browse(query: 'nothing-matches'), isEmpty);
    });

    test('price sorting puts unpriced products last', () {
      final lowHigh = catalog.browse(sort: ProductSort.priceLowHigh);
      expect(lowHigh.first.id, 'p-aamla');
      expect(lowHigh.last.id, 'p-jalinus');
      final highLow = catalog.browse(sort: ProductSort.priceHighLow);
      expect(highLow.first.id, 'p-honey');
      expect(highLow.last.id, 'p-jalinus');
    });
  });

  group('cart', () {
    Product product(String id) => catalog.productById(id)!;

    test('adds items and totals with delivery fee', () {
      expect(cart.add(product('p-aamla')), isNull);
      expect(cart.add(product('p-aamla')), isNull);
      expect(cart.itemCount, 2);
      expect(cart.subtotal, 400);
      expect(cart.deliveryFee, 200);
      expect(cart.total, 600);
      expect(cart.amountToFreeDelivery, 2600);
    });

    test('free delivery above the threshold', () {
      cart.add(product('p-honey'), quantity: 2);
      expect(cart.subtotal, 4000);
      expect(cart.deliveryFee, 0);
      expect(cart.amountToFreeDelivery, isNull);
    });

    test('refuses unpriced and sold-out products without crashing', () {
      expect(cart.add(product('p-jalinus')), contains('price'));
      expect(cart.add(product('p-soldout')), contains('out of stock'));
      expect(cart.isEmpty, isTrue);
    });

    test('never exceeds available stock', () {
      expect(cart.add(product('p-chia'), quantity: 2), isNull);
      expect(cart.add(product('p-chia'), quantity: 5), 'Only 3 available.');
      expect(cart.quantityOf('p-chia'), 3);
      expect(cart.add(product('p-chia')), 'Only 3 available.');
      cart.setQuantity('p-chia', 50);
      expect(cart.quantityOf('p-chia'), 3);
      cart.setQuantity('p-chia', 0);
      expect(cart.quantityOf('p-chia'), 0);
    });

    test('items removed from the store are flagged, not crashed on', () async {
      cart.add(product('p-aamla'));
      cart.add(product('p-honey'));
      api.products = testProducts.where((p) => p.id != 'p-aamla').toList();
      await catalog.load();
      expect(cart.hasUnavailableItems, isTrue);
      expect(cart.lines.firstWhere((l) => l.productId == 'p-aamla').unavailableReason,
          'No longer available');
      expect(cart.subtotal, 2000);
      expect(cart.toCheckoutLines().map((l) => l.productId), ['p-honey']);
      cart.removeUnavailable();
      expect(cart.hasUnavailableItems, isFalse);
    });

    test('is saved to storage and restored', () async {
      cart.add(product('p-aamla'), quantity: 4);
      await Future<void>.delayed(Duration.zero);
      expect(storage.saved, {'p-aamla': 4});

      final restored = CartController(catalog, storage: storage);
      await Future<void>.delayed(Duration.zero);
      expect(restored.quantityOf('p-aamla'), 4);
      restored.dispose();
    });
  });

  group('offline demo mode', () {
    test('provides in-memory data when the backend is unavailable', () async {
      final demo = DemoStoreApi();
      final categories = await demo.fetchCategories();
      final products = await demo.fetchProducts();
      expect(categories, isNotEmpty);
      expect(products, isNotEmpty);
      expect(categories.first.name, 'Herbs');
      expect(products.first.name, 'Aamla Indian');
    });
  });

  group('orders', () {
    test('checkout sends only ids and quantities, never prices', () async {
      final session = SessionController(api);
      final orders = OrdersController(api, session);
      await session.signIn(email: 'ali@example.com', password: 'correct-password');

      cart.add(catalog.productById('p-chia')!, quantity: 2);
      final order = await orders.place(
        lines: cart.toCheckoutLines(),
        details: const CheckoutDetails(
          customerName: 'Ali',
          phone: '03001234567',
          address: 'House 1, Street 2',
          city: 'Islamabad',
        ),
      );
      expect(api.lastCheckout!.single.toJson(), {'product_id': 'p-chia', 'quantity': 2});
      expect(order.total, 1800);
      expect(orders.orders.first.orderNumber, order.orderNumber);

      await orders.cancel(order.id);
      expect(orders.orders.first.status, OrderStatus.cancelled);

      orders.dispose();
      session.dispose();
    });

    test('checkout requires sign-in', () async {
      final session = SessionController(api);
      final orders = OrdersController(api, session);
      expect(
        () => orders.place(
          lines: const [CheckoutLine(productId: 'p-aamla', quantity: 1)],
          details: const CheckoutDetails(customerName: 'A', phone: '1', address: 'x'),
        ),
        throwsA(isA<StoreException>()),
      );
      orders.dispose();
      session.dispose();
    });
  });
}
