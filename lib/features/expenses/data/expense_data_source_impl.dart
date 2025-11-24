import 'package:hive/hive.dart';
import '../models/expenses_model.dart';
import 'expense_data_source.dart';

class ExpenseDataSourceImpl implements ExpenseDataSource {
  final Box<ExpenseModel> box;

  ExpenseDataSourceImpl(this.box);

  @override
  Future<ExpenseModel> add(ExpenseModel expense) async {
    await box.put(expense.id, expense);
    return expense;
  }

  @override
  Future<void> delete(String id) async {
    await box.delete(id);
  }

  @override
  Future<List<ExpenseModel>> getAll() async {
    final list = box.values.toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  Future<List<ExpenseModel>> getByPet(String petId) async {
    final list = box.values.where((e) => e.petId == petId).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  Future<ExpenseModel> update(ExpenseModel expense) async {
    await box.put(expense.id, expense);
    return expense;
  }
}
