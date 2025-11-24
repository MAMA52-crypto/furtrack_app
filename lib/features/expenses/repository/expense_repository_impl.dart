import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../data/expense_data_source.dart';
import '../models/expenses_model.dart';
import 'expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseDataSource ds;

  ExpenseRepositoryImpl(this.ds);

  @override
  Future<Either<Failure, ExpenseModel>> add(ExpenseModel expense) async {
    try {
      final e = await ds.add(expense);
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
  Future<Either<Failure, List<ExpenseModel>>> getAll() async {
    try {
      final list = await ds.getAll();
      return Right(list);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ExpenseModel>>> getByPet(String petId) async {
    try {
      final list = await ds.getByPet(petId);
      return Right(list);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, ExpenseModel>> update(ExpenseModel expense) async {
    try {
      final e = await ds.update(expense);
      return Right(e);
    } catch (err) {
      return Left(Failure(err.toString()));
    }
  }
}
