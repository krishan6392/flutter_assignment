import 'package:hive/hive.dart';
part 'budget_model.g.dart'; // ← This line must be here!

@HiveType(typeId: 2)
class BudgetModel extends HiveObject {
  @HiveField(0)
  final String category;

  @HiveField(1)
  final double limit;

  @HiveField(2)
  final int month;

  @HiveField(3)
  final int year;

  BudgetModel({
    required this.category,
    required this.limit,
    required this.month,
    required this.year,
  });

  BudgetModel copyWith({
    String? category,
    double? limit,
    int? month,
    int? year,
  }) {
    return BudgetModel(
      category: category ?? this.category,
      limit: limit ?? this.limit,
      month: month ?? this.month,
      year: year ?? this.year,
    );
  }
}
