import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'expense.g.dart';

@JsonSerializable()
@HiveType(typeId: 1)
class Expense extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amountLocal;

  @HiveField(2)
  final double amountHome;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  final String description;

  Expense({
    required this.id,
    required this.amountLocal,
    required this.amountHome,
    required this.category,
    required this.timestamp,
    required this.description,
  });

  factory Expense.fromJson(Map<String, dynamic> json) => _$ExpenseFromJson(json);
  Map<String, dynamic> toJson() => _$ExpenseToJson(this);
}
