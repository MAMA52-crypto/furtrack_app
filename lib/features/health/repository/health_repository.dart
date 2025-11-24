import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../models/health_record.dart';

abstract class HealthRepository {
  Future<Either<Failure, List<HealthRecord>>> getAllRecords();
  Future<Either<Failure, List<HealthRecord>>> getRecordsForPet(String petId);
  Future<Either<Failure, HealthRecord>> addRecord(HealthRecord record);
  Future<Either<Failure, HealthRecord>> updateRecord(HealthRecord record);
  Future<Either<Failure, void>> deleteRecord(String id);
}
