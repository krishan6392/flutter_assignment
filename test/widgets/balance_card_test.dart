import 'package:flutter/material.dart';
import 'package:flutter_assignment/screens/dashboard/widgets/balance_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('BalanceCard displays correctly', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: Scaffold(body: BalanceCard())),
      ),
    );

    expect(find.text('Current Balance'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Expenses'), findsOneWidget);
  });
}
