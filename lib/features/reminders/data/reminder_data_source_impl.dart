import 'package:hive/hive.dart';
import '../models/reminder_model.dart';
import 'reminder_data_source.dart';

class ReminderDataSourceImpl implements ReminderDataSource {
  final Box<ReminderModel> box;
  ReminderDataSourceImpl(this.box);

  @override
  Future<ReminderModel> add(ReminderModel reminder) async {
    await box.put(reminder.id, reminder);
    return reminder;
  }

  @override
  Future<void> delete(String id) async {
    await box.delete(id);
  }

  @override
  Future<List<ReminderModel>> getAll() async {
    final list = box.values.toList();
    list.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return list;
  }

  @override
  Future<ReminderModel> update(ReminderModel reminder) async {
    await box.put(reminder.id, reminder);
    return reminder;
  }
}
