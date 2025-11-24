import 'package:hive/hive.dart';
import '../models/health_record.dart';
import 'health_data_source.dart';

class HealthDataSourceImpl implements HealthDataSource {
  final Box<HealthRecord> box;

  HealthDataSourceImpl(this.box);

  @override
  Future<HealthRecord> addRecord(HealthRecord record) async {
    await box.put(record.id, record);
    return record;
  }

  @override
  Future<void> deleteRecord(String id) async {
    await box.delete(id);
  }

  @override
  Future<List<HealthRecord>> getAllRecords() async {
    final list = box.values.toList();
    // sort newest first
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  Future<List<HealthRecord>> getRecordsForPet(String petId) async {
    final list = box.values.where((r) => r.petId == petId).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  Future<HealthRecord> updateRecord(HealthRecord record) async {
    await box.put(record.id, record);
    return record;
  }
}
