import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../pets/providers/pet_providers.dart';
import '../providers/health_providers.dart';
import '../../pets/models/pet_model.dart';
import 'add_health_record_screen.dart';
import 'edit_health_record_screen.dart';
import '../models/health_record.dart';
import 'dart:io';

class HealthHomeScreen extends ConsumerWidget {
  const HealthHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final healthState = ref.watch(healthControllerProvider);
    final petsState = ref.watch(petControllerProvider);

    if (healthState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final records = healthState.records;

    return Scaffold(
      appBar: AppBar(title: const Text('Health Records')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddHealthRecordScreen())),
        child: const Icon(Icons.add),
      ),
      body: records.isEmpty
          ? const Center(child: Text('No health records yet'))
          : ListView.builder(
              itemCount: records.length,
              itemBuilder: (context, i) {
                final r = records[i];
                final pet = petsState.pets.firstWhere(
                    (p) => p.id == r.petId,
                    orElse: () => PetModel(
                        id: r.petId,
                        name: 'Unknown',
                        species: '',
                        breed: '',
                        birthdate: null,
                        gender: '',
                        notes: '',
                        photoPath: null));
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: r.photoPath != null
                          ? FileImage(File(r.photoPath!))
                          : const AssetImage('assets/default_pet.png')
                              as ImageProvider,
                    ),
                    title: Text('${r.title} — ${r.type}'),
                    subtitle: Text('${pet.name} • ${r.date.toLocal().toString().split(" ").first}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => EditHealthRecordScreen(record: r)));
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            ref.read(healthControllerProvider.notifier).deleteRecord(r.id);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
