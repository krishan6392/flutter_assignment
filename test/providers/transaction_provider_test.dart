import 'package:flutter_assignment/data/models/transaction_model.dart';
import 'package:flutter_assignment/providers/transaction_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  setUpAll(() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TransactionModelAdapter());
    Hive.registerAdapter(TransactionTypeAdapter());
  });

  setUp(() async {
    await Hive.openBox<TransactionModel>('transactions');
  });

  tearDown(() async {
    await Hive.box<TransactionModel>('transactions').clear();
    await Hive.close();
  });

  group('TransactionNotifier', () {
    test('should calculate total income correctly', () async {
      final notifier = TransactionNotifier();

      await notifier.addTransaction(
        TransactionModel(
          id: '1',
          title: 'Salary',
          amount: 5000.0,
          category: 'Income',
          date: DateTime.now(),
          type: TransactionType.income,
        ),
      );

      expect(notifier.totalIncome, 5000.0);
    });

    test('should calculate total expenses correctly', () async {
      final notifier = TransactionNotifier();

      await notifier.addTransaction(
        TransactionModel(
          id: '2',
          title: 'Rent',
          amount: 1000.0,
          category: 'Bills',
          date: DateTime.now(),
          type: TransactionType.expense,
        ),
      );

      expect(notifier.totalExpenses, 1000.0);
    });

    test('should calculate balance correctly', () async {
      final notifier = TransactionNotifier();

      await notifier.addTransaction(
        TransactionModel(
          id: '1',
          title: 'Salary',
          amount: 5000.0,
          category: 'Income',
          date: DateTime.now(),
          type: TransactionType.income,
        ),
      );

      await notifier.addTransaction(
        TransactionModel(
          id: '2',
          title: 'Rent',
          amount: 1000.0,
          category: 'Bills',
          date: DateTime.now(),
          type: TransactionType.expense,
        ),
      );

      expect(notifier.balance, 4000.0);
    });

    test('should group expenses by category', () async {
      final notifier = TransactionNotifier();

      await notifier.addTransaction(
        TransactionModel(
          id: '1',
          title: 'Lunch',
          amount: 50.0,
          category: 'Food',
          date: DateTime.now(),
          type: TransactionType.expense,
        ),
      );

      await notifier.addTransaction(
        TransactionModel(
          id: '2',
          title: 'Dinner',
          amount: 75.0,
          category: 'Food',
          date: DateTime.now(),
          type: TransactionType.expense,
        ),
      );

      final expensesByCategory = notifier.expensesByCategory;
      expect(expensesByCategory['Food'], 125.0);
    });
  });
}
