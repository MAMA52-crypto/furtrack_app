import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet_model.dart';
import '../providers/pet_providers.dart';

class EditPetScreen extends ConsumerStatefulWidget {
  final PetModel pet;

  const EditPetScreen({super.key, required this.pet});

  @override
  ConsumerState<EditPetScreen> createState() => _EditPetScreenState();
}

class _EditPetScreenState extends ConsumerState<EditPetScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Pet")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          initialValue: {
            "name": pet.name,
            "species": pet.species,
            "breed": pet.breed,
            "birthdate": pet.birthdate,
            "gender": pet.gender,
            "notes": pet.notes,
          },
          child: ListView(
            children: [
              FormBuilderTextField(
                name: "name",
                decoration: const InputDecoration(labelText: "Pet Name"),
              ),

              const SizedBox(height: 12),
              FormBuilderTextField(
                name: "species",
                decoration: const InputDecoration(labelText: "Species"),
              ),

              const SizedBox(height: 12),
              FormBuilderTextField(
                name: "breed",
                decoration: const InputDecoration(labelText: "Breed"),
              ),

              const SizedBox(height: 12),
              FormBuilderDateTimePicker(
                name: "birthdate",
                decoration: const InputDecoration(labelText: "Birthdate"),
              ),

              const SizedBox(height: 12),
              FormBuilderTextField(
                name: "gender",
                decoration: const InputDecoration(labelText: "Gender"),
              ),

              const SizedBox(height: 12),
              FormBuilderTextField(
                name: "notes",
                decoration: const InputDecoration(labelText: "Notes"),
                maxLines: 3,
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.saveAndValidate()) {
                    final data = _formKey.currentState!.value;

                    final updatedPet = pet.copyWith(
                      name: data["name"],
                      species: data["species"],
                      breed: data["breed"],
                      birthdate: data["birthdate"],
                      gender: data["gender"],
                      notes: data["notes"],
                    );

                    ref.read(petControllerProvider.notifier).updatePet(updatedPet);

                    Navigator.pop(context);
                  }
                },
                child: const Text("Save Changes"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
