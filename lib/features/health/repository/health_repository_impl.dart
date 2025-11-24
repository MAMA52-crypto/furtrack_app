import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../data/health_data_source.dart';
import '../models/health_record.dart';
import 'health_repository.dart';

class HealthRepositoryImpl implements HealthRepository {
  final HealthDataSource dataSource;

  HealthRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, HealthRecord>> addRecord(HealthRecord record) async {
    try {
      final res = await dataSource.addRecord(record);
      return Right(res);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRecord(String id) async {
    try {
      await dataSource.deleteRecord(id);
      return const Right(null);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HealthRecord>>> getAllRecords() async {
    try {
      final res = await dataSource.getAllRecords();
      return Right(res);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HealthRecord>>> getRecordsForPet(String petId) async {
    try {
      final res = await dataSource.getRecordsForPet(petId);
      return Right(res);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, HealthRecord>> updateRecord(HealthRecord record) async {
    try {
      final res = await dataSource.updateRecord(record);
      return Right(res);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
