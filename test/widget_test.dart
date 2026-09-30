// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:herbal_store/main.dart';
import 'package:herbal_store/models/store_order.dart';

void main() {
  testWidgets(
    'browse exposes care categories without guessed medicine prices',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1000, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const HerbalStoreApp());
      expect(find.text('HERBS'), findsWidgets);
      expect(find.text('PACKED ITEMS'), findsWidgets);
      expect(find.text('PREMIUM PRODUCTS'), findsWidgets);
      expect(find.text('STOMACH CARE MEDICINE'), findsNothing);

      await tester.tap(find.text('Browse'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('MEDICINES'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('STOMACH CARE MEDICINE').first);
      await tester.pumpAndSettle();

      expect(find.text('Pachnol'), findsOneWidget);
      expect(find.text('PRICE PENDING'), findsWidgets);
      expect(find.text('PRICE NOT VERIFIED'), findsWidgets);
      expect(find.text('ADD TO BAG'), findsNothing);
    },
  );

  testWidgets('search finds products across all categories', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const HerbalStoreApp());
    await tester.tap(find.text('Browse'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Tulsi');
    await tester.pumpAndSettle();

    expect(find.text('Tulsi Tea Blend'), findsOneWidget);
    expect(find.text('Ispagol Boosi'), findsNothing);
  });

  testWidgets('customer can favourite, checkout, and manage order status', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const HerbalStoreApp());

    expect(find.text('BOTANICAL GOODS'), findsOneWidget);
    expect(find.text('HERBS'), findsWidgets);
    expect(find.text('PACKED ITEMS'), findsWidgets);
    expect(find.text('PREMIUM PRODUCTS'), findsWidgets);

    await tester.tap(find.byTooltip('Add to favourites').first);
    await tester.pump();
    await tester.tap(find.byTooltip('Favourites'));
    await tester.pumpAndSettle();
    expect(find.text('Ispagol Boosi'), findsNWidgets(2));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('ADD TO BAG').first);
    await tester.pump();
    await tester.tap(find.byTooltip('Shopping bag'));
    await tester.pumpAndSettle();
    expect(find.text('Total  Rs 600'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Sam Customer');
    await tester.enterText(fields.at(1), '03001234567');
    await tester.enterText(fields.at(2), '12 Garden Road');
    await tester.tap(find.text('Place order'));
    await tester.pumpAndSettle();

    expect(find.text('YOUR ACCOUNT'), findsOneWidget);
    expect(find.text('Sam Customer'), findsOneWidget);
    expect(find.textContaining('HF-'), findsNWidgets(2));

    await tester.tap(find.text('Admin'));
    await tester.pumpAndSettle();
    expect(find.text('ORDER MANAGEMENT'), findsOneWidget);
    expect(find.byType(DropdownButton<OrderStatus>), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<OrderStatus>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmed').last);
    await tester.pumpAndSettle();
    expect(find.text('Confirmed'), findsNWidgets(2));
  });
}
