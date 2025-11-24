import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/reminder_model.dart';
import '../data/reminder_data_source_impl.dart';
import '../repository/reminder_repository_impl.dart';
import '../controllers/reminder_controller.dart';

// Hive box provider
final remindersBoxProvider = Provider<Box<ReminderModel>>((ref) {
  return Hive.box<ReminderModel>('remindersBox');
});

// data source
final reminderDataSourceProvider = Provider((ref) {
  final box = ref.read(remindersBoxProvider);
  return ReminderDataSourceImpl(box);
});

// repository
final reminderRepositoryProvider = Provider((ref) {
  return ReminderRepositoryImpl(ref.read(reminderDataSourceProvider));
});

// controller
final reminderControllerProvider = StateNotifierProvider<ReminderController, ReminderState>((ref) {
  return ReminderController(ref.read(reminderRepositoryProvider));
});
