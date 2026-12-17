import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:herbal_store/models/assistant_chat.dart';
import 'package:herbal_store/models/assistant_reply.dart';
import 'package:herbal_store/services/store_api.dart';
import 'package:herbal_store/ui/screens/assistant_screen.dart';
import 'package:provider/provider.dart';

import 'fake_store_api.dart';

class _RetryApi extends FakeStoreApi {
  final requests = <List<AssistantMessage>>[];

  @override
  Future<AssistantReply> askAssistant({
    required String message,
    required List<AssistantMessage> history,
  }) async {
    requests.add(history);
    if (requests.length == 1) throw const StoreException('Please try again.');
    return AssistantReply(message: 'Reply to $message');
  }
}

class _MultiProductApi extends FakeStoreApi {
  @override
  Future<AssistantReply> askAssistant({
    required String message,
    required List<AssistantMessage> history,
  }) async => AssistantReply(
    message: 'Matching products',
    recommendations: [
      for (final product in testProducts.take(3))
        AssistantRecommendation(product: product, evidence: product.name),
    ],
  );
}

void main() {
  testWidgets('long replies show the first product without scrolling back', (
    tester,
  ) async {
    final api = _MultiProductApi();
    addTearDown(api.dispose);
    await tester.pumpWidget(
      Provider<StoreApi>.value(
        value: api,
        child: const MaterialApp(home: AssistantScreen()),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Show products');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();
    final viewport = tester.getRect(find.byType(ListView));
    expect(
      viewport.contains(tester.getCenter(find.text('Matching products'))),
      isTrue,
    );
    expect(
      viewport.contains(tester.getCenter(find.text(testProducts.first.name))),
      isTrue,
    );
  });

  testWidgets(
    'retry restores the message and sends only recent successful exchanges',
    (tester) async {
      final api = _RetryApi();
      addTearDown(api.dispose);
      await tester.pumpWidget(
        Provider<StoreApi>.value(
          value: api,
          child: const MaterialApp(home: AssistantScreen()),
        ),
      );
      final input = find.byType(TextField);
      final send = find.byTooltip('Send message');
      await tester.enterText(input, 'Almond Oil');
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(find.text('Please try again.'), findsOneWidget);
      expect(tester.widget<TextField>(input).controller!.text, 'Almond Oil');
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(api.requests.last, isEmpty);
      expect(find.text('Reply to Almond Oil'), findsOneWidget);
      for (final item in ['Chia', 'Sesame', 'Cashews']) {
        await tester.enterText(input, item);
        await tester.tap(send);
        await tester.pumpAndSettle();
      }
      expect(api.requests.last.map((item) => item.content), [
        'Chia',
        'Reply to Chia',
        'Sesame',
        'Reply to Sesame',
      ]);
    },
  );
}
