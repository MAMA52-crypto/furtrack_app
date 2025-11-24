import '../models/health_record.dart';

abstract class HealthDataSource {
  Future<List<HealthRecord>> getAllRecords();
  Future<List<HealthRecord>> getRecordsForPet(String petId);
  Future<HealthRecord> addRecord(HealthRecord record);
  Future<HealthRecord> updateRecord(HealthRecord record);
  Future<void> deleteRecord(String id);
}
