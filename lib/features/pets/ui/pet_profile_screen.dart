import 'dart:io';
import 'package:flutter/material.dart';
import 'edit_pet_screen.dart';
import '../models/pet_model.dart';
import '../providers/pet_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PetProfileScreen extends ConsumerWidget {
  final PetModel pet;

  const PetProfileScreen({super.key, required this.pet});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditPetScreen(pet: pet),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              ref.read(petControllerProvider.notifier).deletePet(pet.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: pet.photoPath != null
                  ? Image.file(File(pet.photoPath!), fit: BoxFit.cover).image
                  : const AssetImage("assets/default_pet.png"),
            ),
          ),
          const SizedBox(height: 20),

          ListTile(
            title: const Text("Species"),
            subtitle: Text(pet.species),
          ),
          ListTile(
            title: const Text("Breed"),
            subtitle: Text(pet.breed),
          ),
          ListTile(
            title: const Text("Gender"),
            subtitle: Text(pet.gender),
          ),
          ListTile(
            title: const Text("Birthdate"),
            subtitle: Text(pet.birthdate?.toIso8601String() ?? "Not set"),
          ),
          ListTile(
            title: const Text("Notes"),
            subtitle: Text(pet.notes),
          ),
        ],
      ),
    );
  }
}
