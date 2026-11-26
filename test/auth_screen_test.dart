import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:herbal_store/state/session_controller.dart';
import 'package:herbal_store/ui/screens/auth_screen.dart';
import 'package:provider/provider.dart';

import 'fake_store_api.dart';

void main() {
  testWidgets('signup does not send confirmation when email entries differ', (
    tester,
  ) async {
    final api = FakeStoreApi();
    addTearDown(api.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SessionController(api),
        child: const MaterialApp(home: AuthScreen()),
      ),
    );

    await tester.tap(find.text('Create account').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Test Customer');
    await tester.enterText(find.byType(TextFormField).at(1), '03001234567');
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'customer@example.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(3),
      'different@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(4), 'password123');

    final createAccountButton = find.widgetWithText(
      FilledButton,
      'Create account',
    );
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pumpAndSettle();

    expect(find.text('Email addresses do not match'), findsOneWidget);
    expect(api.signUpCalls, 0);
  });

  testWidgets('signup submits after matching valid email entries', (
    tester,
  ) async {
    final api = FakeStoreApi();
    addTearDown(api.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SessionController(api),
        child: const MaterialApp(home: AuthScreen()),
      ),
    );

    await tester.tap(find.text('Create account').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Test Customer');
    await tester.enterText(find.byType(TextFormField).at(1), '03001234567');
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'customer@example.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(3),
      ' Customer@Example.com ',
    );
    await tester.enterText(find.byType(TextFormField).at(4), 'password123');

    final createAccountButton = find.widgetWithText(
      FilledButton,
      'Create account',
    );
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pumpAndSettle();

    expect(api.signUpCalls, 1);
  });
}
