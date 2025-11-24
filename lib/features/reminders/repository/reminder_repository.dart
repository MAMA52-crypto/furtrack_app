import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../models/reminder_model.dart';

abstract class ReminderRepository {
  Future<Either<Failure, ReminderModel>> add(ReminderModel r);
  Future<Either<Failure, List<ReminderModel>>> getAll();
  Future<Either<Failure, ReminderModel>> update(ReminderModel r);
  Future<Either<Failure, void>> delete(String id);
}
