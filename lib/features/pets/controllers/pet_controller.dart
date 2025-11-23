import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet_model.dart';
import '../repository/pet_repository.dart';
import '../../../core/failure.dart';
import 'package:dartz/dartz.dart';

class PetState {
  final List<PetModel> pets;
  final bool isLoading;
  final Failure? failure;

  PetState({
    required this.pets,
    this.isLoading = false,
    this.failure,
  });

  PetState copyWith({
    List<PetModel>? pets,
    bool? isLoading,
    Failure? failure,
  }) {
    return PetState(
      pets: pets ?? this.pets,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }
}

class PetController extends StateNotifier<PetState> {
  final PetRepository repository;

  PetController(this.repository) : super(PetState(pets: [])) {
    loadPets();
  }

  // -------------------------------
  // LOAD ALL PETS
  // -------------------------------
  Future<void> loadPets() async {
    state = state.copyWith(isLoading: true);

    final result = await repository.getAllPets();

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, failure: failure),
      (pets) =>
          state = state.copyWith(isLoading: false, pets: pets),
    );
  }

  // -------------------------------
  // ADD PET
  // -------------------------------
  Future<void> addPet(PetModel pet) async {
    state = state.copyWith(isLoading: true);

    final result = await repository.addPet(pet);

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, failure: failure),
      (addedPet) {
        final updatedList = [...state.pets, addedPet];
        state = state.copyWith(isLoading: false, pets: updatedList);
      },
    );
  }

  // -------------------------------
  // UPDATE PET
  // -------------------------------
  Future<void> updatePet(PetModel pet) async {
    state = state.copyWith(isLoading: true);

    final result = await repository.updatePet(pet);

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, failure: failure),
      (updatedPet) {
        final updatedList = state.pets
            .map((p) => p.id == updatedPet.id ? updatedPet : p)
            .toList();
        state = state.copyWith(isLoading: false, pets: updatedList);
      },
    );
  }

  // -------------------------------
  // DELETE PET
  // -------------------------------
  Future<void> deletePet(String id) async {
    state = state.copyWith(isLoading: true);

    final result = await repository.deletePet(id);

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, failure: failure),
      (_) {
        final updatedList = state.pets.where((p) => p.id != id).toList();
        state = state.copyWith(isLoading: false, pets: updatedList);
      },
    );
  }
}
