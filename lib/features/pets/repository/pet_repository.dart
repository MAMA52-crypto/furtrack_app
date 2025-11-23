import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../models/pet_model.dart';

abstract class PetRepository {
  Future<Either<Failure, List<PetModel>>> getAllPets();
  Future<Either<Failure, PetModel>> addPet(PetModel pet);
  Future<Either<Failure, PetModel>> updatePet(PetModel pet);
  Future<Either<Failure, void>> deletePet(String id);
}
