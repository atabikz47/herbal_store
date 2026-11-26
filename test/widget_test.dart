import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:herbal_store/main.dart';
import 'package:herbal_store/state/nav_controller.dart';
import 'package:herbal_store/state/cart_controller.dart';
import 'package:herbal_store/ui/screens/app_shell.dart';
import 'package:herbal_store/ui/theme.dart';
import 'package:provider/provider.dart';

import 'fake_store_api.dart';

void main() {
  setUpAll(() => AppFonts.useGoogleFonts = false);

  testWidgets(
    'storefront loads products, searches, adds to bag and asks to sign in at checkout',
    (tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final api = FakeStoreApi();
      addTearDown(api.dispose);
      await tester.pumpWidget(
        HerbifyApp(api: api, cartStorage: MemoryCartStorage()),
      );
      await tester.pumpAndSettle();

      // The store contact and assistant actions are immediately discoverable.
      expect(find.text('Consult a professional on WhatsApp'), findsOneWidget);

      await tester.tap(find.text('Ask our herbal assistant'));
      await tester.pumpAndSettle();
      expect(find.text('Herbal assistant'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField),
        'Show me products with documented details',
      );
      await tester.tap(find.byTooltip('Send message'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'I can help you find store products using their listed details.',
        ),
        findsOneWidget,
      );
      expect(find.text('Assistant test product'), findsOneWidget);
      expect(find.text('“Test store benefit and usage.”'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Browse below the assistant actions to reach the product rails.
      await tester.scrollUntilVisible(
        find.text('Featured'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Featured'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Honey Bari'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Honey Bari'), findsWidgets);

      // There is no admin switch anywhere in the customer app.
      await tester.tap(find.byIcon(Icons.person_outline_rounded));
      await tester.pumpAndSettle();
      expect(find.textContaining('Admin'), findsNothing);
      expect(find.text('Sign in or create account'), findsOneWidget);

      // Shop + search.
      await tester.tap(find.byIcon(Icons.storefront_outlined));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'chia');
      await tester.pumpAndSettle();
      expect(find.text('Chia Seeds'), findsOneWidget);
      expect(find.text('Aamla Indian'), findsNothing);
      expect(find.text('1 product'), findsOneWidget);

      // Add to bag.
      await tester.tap(find.byTooltip('Add to bag'));
      await tester.pump();
      expect(find.text('Chia Seeds added to your bag'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Bag shows server-style totals: 800 + 200 delivery.
      await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
      await tester.pumpAndSettle();
      expect(
        Provider.of<NavController>(
          tester.element(find.byType(AppShell)),
          listen: false,
        ).tab,
        AppTab.bag,
      );
      expect(find.text('Your bag (1)'), findsOneWidget);
      expect(find.text('Checkout · Rs 1,000'), findsOneWidget);

      // Signed-out customers are asked to sign in before checkout.
      // Invoke the callback directly because this nested-tab footer misses
      // pointer hit-testing in the widget-test viewport.
      final checkoutButton = tester.widget<FilledButton>(
        find.ancestor(
          of: find.text('Checkout · Rs 1,000'),
          matching: find.byType(FilledButton),
        ),
      );
      checkoutButton.onPressed!();
      await tester.pumpAndSettle();
      expect(find.text('Welcome back'), findsOneWidget);
    },
  );
}
