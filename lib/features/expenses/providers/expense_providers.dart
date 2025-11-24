
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/expenses_model.dart';
import '../data/expense_data_source_impl.dart';
import '../repository/expense_repository_impl.dart';
import '../controllers/expense_controller.dart';

// Hive box provider
final expenseBoxProvider = Provider<Box<ExpenseModel>>((ref) {      
  return Hive.box<ExpenseModel>('expensesBox');
});


// Data source provider
final expenseDataSourceProvider = Provider<ExpenseDataSourceImpl>((ref) {
  final box = ref.read(expenseBoxProvider);
  return ExpenseDataSourceImpl(box);
});  

// Repository provider
final expenseRepositoryProvider = Provider((ref) {
  return ExpenseRepositoryImpl(ref.read(expenseDataSourceProvider));
});

// Controller provider
final expenseControllerProvider =
    StateNotifierProvider<ExpenseController, ExpenseState>((ref) {
  return ExpenseController(ref.read(expenseRepositoryProvider));
});



