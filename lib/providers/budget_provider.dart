import 'package:flutter_riverpod/legacy.dart';
import '../data/models/budget_model.dart';
import '../data/storage/hive_storage.dart';

final budgetProvider = StateNotifierProvider<BudgetNotifier, List<BudgetModel>>(
  (ref) => BudgetNotifier(),
);

class BudgetNotifier extends StateNotifier<List<BudgetModel>> {
  BudgetNotifier() : super([]) {
    _loadBudgets();
  }

  void _loadBudgets() {
    final now = DateTime.now();
    state = HiveStorage.getBudgetsForMonth(now.month, now.year);
  }

  Future<void> addBudget(BudgetModel budget) async {
    await HiveStorage.addBudget(budget);
    _loadBudgets();
  }

  Future<void> deleteBudget(String category) async {
    final now = DateTime.now();
    await HiveStorage.deleteBudget(category, now.month, now.year);
    _loadBudgets();
  }

  BudgetModel? getBudgetForCategory(String category) {
    try {
      return state.firstWhere((b) => b.category == category);
    } catch (e) {
      return null;
    }
  }
}
