import '../models/expenses_model.dart';

abstract class ExpenseDataSource {
  Future<ExpenseModel> add(ExpenseModel expense);
  Future<void> delete(String id);
  Future<List<ExpenseModel>> getAll();
  Future<List<ExpenseModel>> getByPet(String petId);
  Future<ExpenseModel> update(ExpenseModel expense);
}
