import 'package:hive/hive.dart';
import '../models/pet_model.dart';
import 'pet_data_source.dart';

class PetDataSourceImpl implements PetDataSource {
  final Box<PetModel> box;

  PetDataSourceImpl(this.box);

  @override
  Future<List<PetModel>> getAllPets() async {
    return box.values.toList();
  }

  @override
  Future<PetModel> addPet(PetModel pet) async {
    await box.put(pet.id, pet);
    return pet;
  }

  @override
  Future<PetModel> updatePet(PetModel pet) async {
    await box.put(pet.id, pet);
    return pet;
  }

  @override
  Future<void> deletePet(String id) async {
    await box.delete(id);
  }
}
