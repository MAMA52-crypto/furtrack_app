import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../models/expenses_model.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, ExpenseModel>> add(ExpenseModel expense);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, List<ExpenseModel>>> getAll();
  Future<Either<Failure, List<ExpenseModel>>> getByPet(String petId);
  Future<Either<Failure, ExpenseModel>> update(ExpenseModel expense);
}
