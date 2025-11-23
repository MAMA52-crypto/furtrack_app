import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/pet_providers.dart';
import '../models/pet_model.dart';
import 'add_pet_screen.dart';
import 'pet_profile_screen.dart';
import 'dart:io';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petState = ref.watch(petControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("FurTrack"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPetScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: petState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : petState.pets.isEmpty
              ? const Center(child: Text("No pets added yet"))
              : ListView.builder(
                  itemCount: petState.pets.length,
                  itemBuilder: (context, index) {
                    final pet = petState.pets[index];
                    return _PetCard(pet: pet);
                  },
                ),
    );
  }
}

class _PetCard extends StatelessWidget {
  final PetModel pet;

  const _PetCard({required this.pet});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PetProfileScreen(pet: pet)),
        );
      },
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundImage: pet.photoPath != null
                ? Image.file(
                    File(pet.photoPath!),
                    fit: BoxFit.cover,
                  ).image
                : const AssetImage("assets/default_pet.png"),
          ),
          title: Text(pet.name),
          subtitle: Text("${pet.species} • ${pet.breed}"),
        ),
      ),
    );
  }
}
