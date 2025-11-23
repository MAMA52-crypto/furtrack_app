import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/pet_model.dart';
import '../data/pet_data_source.dart';
import '../data/pet_data_source_impl.dart';
import '../repository/pet_repository.dart';
import '../repository/pet_repository_impl.dart';
import '../controllers/pet_controller.dart';



// ---------------------------
// HIVE BOX PROVIDER
// ---------------------------
final petBoxProvider = Provider<Box<PetModel>>((ref) {
  return Hive.box<PetModel>('petsBox');
});

// ---------------------------
// DATA SOURCE PROVIDER
// ---------------------------
final petDataSourceProvider = Provider<PetDataSource>((ref) {
  final box = ref.read(petBoxProvider);
  return PetDataSourceImpl(box);
});

// ---------------------------
// REPOSITORY PROVIDER
// ---------------------------
final petRepositoryProvider = Provider<PetRepository>((ref) {
  final dataSource = ref.read(petDataSourceProvider);
  return PetRepositoryImpl(dataSource);
});

// ---------------------------
// CONTROLLER PROVIDER
// ---------------------------
final petControllerProvider =
    StateNotifierProvider<PetController, PetState>((ref) {
  final repo = ref.read(petRepositoryProvider);
  return PetController(repo);
});
