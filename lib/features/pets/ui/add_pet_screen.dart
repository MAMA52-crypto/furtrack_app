import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:uuid/uuid.dart';
import '../providers/pet_providers.dart';
import '../models/pet_model.dart';

class AddPetScreen extends ConsumerStatefulWidget {
  const AddPetScreen({super.key});

  @override
  ConsumerState<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends ConsumerState<AddPetScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  String? photoPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Pet")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: ListView(
            children: [
              FormBuilderTextField(
                name: "name",
                decoration: const InputDecoration(labelText: "Pet Name"),
                validator: (val) => val == null || val.isEmpty
                    ? "Name is required"
                    : null,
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

                    final pet = PetModel(
                      id: const Uuid().v4(),
                      name: data["name"],
                      species: data["species"] ?? "",
                      breed: data["breed"] ?? "",
                      birthdate: data["birthdate"],
                      gender: data["gender"] ?? "",
                      notes: data["notes"] ?? "",
                      photoPath: photoPath,
                    );

                    ref.read(petControllerProvider.notifier).addPet(pet);

                    Navigator.pop(context);
                  }
                },
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
