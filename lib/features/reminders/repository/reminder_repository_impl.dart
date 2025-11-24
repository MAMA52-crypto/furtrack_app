import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../data/reminder_data_source.dart';
import '../models/reminder_model.dart';
import 'reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderDataSource ds;
  ReminderRepositoryImpl(this.ds);

  @override
  Future<Either<Failure, ReminderModel>> add(ReminderModel r) async {
    try {
      final e = await ds.add(r);
      return Right(e);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try {
      await ds.delete(id);
      return const Right(null);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ReminderModel>>> getAll() async {
    try {
      final list = await ds.getAll();
      return Right(list);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, ReminderModel>> update(ReminderModel r) async {
    try {
      final e = await ds.update(r);
      return Right(e);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }
}
