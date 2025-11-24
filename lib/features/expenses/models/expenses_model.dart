import 'package:hive/hive.dart';

part 'expenses_model.g.dart';

@HiveType(typeId: 3)
class ExpenseModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String petId;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final double amount;

  @HiveField(4)
  final DateTime date;

  @HiveField(5)
  final String notes;

  ExpenseModel({
    required this.id,
    required this.petId,
    required this.category,
    required this.amount,
    required this.date,
    required this.notes,
  });

  ExpenseModel copyWith({
    String? id,
    String? petId,
    String? category,
    double? amount,
    DateTime? date,
    String? notes,
  }) {
    return ExpenseModel(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }

  @override
  String toString() {
    return 'ExpenseModel(id: $id, petId: $petId, category: $category, amount: $amount, date: $date, notes: $notes)';
  }
}
