import '../models/pet_model.dart';

abstract class PetDataSource {
  Future<List<PetModel>> getAllPets();
  Future<PetModel> addPet(PetModel pet);
  Future<PetModel> updatePet(PetModel pet);
  Future<void> deletePet(String id);
}
