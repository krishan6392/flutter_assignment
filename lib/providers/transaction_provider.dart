import 'package:flutter_riverpod/legacy.dart';
import '../data/models/transaction_model.dart';
import '../data/storage/hive_storage.dart';

final transactionProvider =
    StateNotifierProvider<TransactionNotifier, List<TransactionModel>>(
      (ref) => TransactionNotifier(),
    );

class TransactionNotifier extends StateNotifier<List<TransactionModel>> {
  TransactionNotifier() : super([]) {
    _loadTransactions();
  }

  void _loadTransactions() {
    state = HiveStorage.getAllTransactions();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    await HiveStorage.addTransaction(transaction);
    _loadTransactions();
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await HiveStorage.updateTransaction(transaction);
    _loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await HiveStorage.deleteTransaction(id);
    _loadTransactions();
  }

  double get totalIncome {
    return state
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get totalExpenses {
    return state
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get balance => totalIncome - totalExpenses;

  Map<String, double> get expensesByCategory {
    final Map<String, double> result = {};
    for (var transaction in state) {
      if (transaction.type == TransactionType.expense) {
        result[transaction.category] =
            (result[transaction.category] ?? 0) + transaction.amount;
      }
    }
    return result;
  }

  List<TransactionModel> getRecentTransactions(int count) {
    return state.take(count).toList();
  }
}
