import 'package:flutter_assignment/data/models/transaction_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TransactionModel', () {
    test('should create a transaction with all fields', () {
      final transaction = TransactionModel(
        id: '1',
        title: 'Groceries',
        amount: 50.0,
        category: 'Food',
        date: DateTime(2024, 1, 1),
        type: TransactionType.expense,
        description: 'Weekly groceries',
      );

      expect(transaction.id, '1');
      expect(transaction.title, 'Groceries');
      expect(transaction.amount, 50.0);
      expect(transaction.category, 'Food');
      expect(transaction.type, TransactionType.expense);
    });

    test('copyWith should update specified fields', () {
      final original = TransactionModel(
        id: '1',
        title: 'Original',
        amount: 100.0,
        category: 'Food',
        date: DateTime(2024, 1, 1),
        type: TransactionType.expense,
      );

      final updated = original.copyWith(title: 'Updated', amount: 150.0);

      expect(updated.title, 'Updated');
      expect(updated.amount, 150.0);
      expect(updated.category, 'Food'); // unchanged
    });
  });
}
