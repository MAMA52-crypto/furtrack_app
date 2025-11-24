import '../models/reminder_model.dart';

abstract class ReminderDataSource {
  Future<ReminderModel> add(ReminderModel reminder);
  Future<List<ReminderModel>> getAll();
  Future<ReminderModel> update(ReminderModel reminder);
  Future<void> delete(String id);
}
