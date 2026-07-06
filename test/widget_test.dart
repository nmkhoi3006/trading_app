import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradding_app/screens/market_page.dart';

void main() {
  testWidgets('Market tab filters stock quotes', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: MarketTab()));

    expect(find.text('AAPL'), findsOneWidget);
    expect(find.text('NVDA'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'nvidia');
    await tester.pump();

    expect(find.text('AAPL'), findsNothing);
    expect(find.text('NVDA'), findsOneWidget);
  });
}
