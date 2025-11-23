import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../data/pet_data_source.dart';
import '../models/pet_model.dart';
import 'pet_repository.dart';

class PetRepositoryImpl implements PetRepository {
  final PetDataSource dataSource;

  PetRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<PetModel>>> getAllPets() async {
    try {
      final result = await dataSource.getAllPets();
      return Right(result);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PetModel>> addPet(PetModel pet) async {
    try {
      final result = await dataSource.addPet(pet);
      return Right(result);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PetModel>> updatePet(PetModel pet) async {
    try {
      final result = await dataSource.updatePet(pet);
      return Right(result);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deletePet(String id) async {
    try {
      await dataSource.deletePet(id);
      return const Right(null);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
