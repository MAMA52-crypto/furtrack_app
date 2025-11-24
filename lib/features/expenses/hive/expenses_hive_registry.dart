import 'package:hive/hive.dart';
import '../models/expenses_model.dart';
export '../models/expenses_model.dart';

Future<void> registerExpensesHiveAdapters() async {
  // Only register if not already registered
  if (!Hive.isAdapterRegistered(ExpenseModelAdapter().typeId)) {
    Hive.registerAdapter(ExpenseModelAdapter());
  }
}
