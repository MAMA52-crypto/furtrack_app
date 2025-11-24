import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

// Providers
import '../../pets/providers/pet_providers.dart';
import '../providers/health_providers.dart';

// Models
import '../models/health_record.dart';

class AddHealthRecordScreen extends ConsumerStatefulWidget {
  const AddHealthRecordScreen({super.key});

  @override
  ConsumerState<AddHealthRecordScreen> createState() =>
      _AddHealthRecordScreenState();
}

class _AddHealthRecordScreenState
    extends ConsumerState<AddHealthRecordScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  final uuid = const Uuid();

  @override
  Widget build(BuildContext context) {
    final petsState = ref.watch(petControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Health Record')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: ListView(
            children: [
              // Choose Pet ---------------------------------------
              FormBuilderDropdown<String>(
                name: 'petId',
                decoration: const InputDecoration(
                  labelText: 'Pet',
                  border: OutlineInputBorder(),
                ),
                items: petsState.pets
                    .map((p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(p.name),
                        ))
                    .toList(),
                validator: (v) => v == null ? 'Choose a pet' : null,
              ),
              const SizedBox(height: 16),

              // Record Type ----------------------------------------
              FormBuilderDropdown<String>(
                name: 'type',
                decoration: const InputDecoration(
                  labelText: 'Record Type',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Vaccine', child: Text('Vaccine')),
                  DropdownMenuItem(value: 'Checkup', child: Text('Checkup')),
                  DropdownMenuItem(value: 'Medication', child: Text('Medication')),
                  DropdownMenuItem(value: 'Deworming', child: Text('Deworming')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                validator: (v) => v == null ? 'Choose a type' : null,
              ),
              const SizedBox(height: 16),

              // Title ---------------------------------------------
              FormBuilderTextField(
                name: 'title',
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              // Date ---------------------------------------------
              FormBuilderDateTimePicker(
                name: 'date',
                decoration: const InputDecoration(
                  labelText: 'Date',
                  border: OutlineInputBorder(),
                ),
                initialDate: DateTime.now(),
                inputType: InputType.date,
              ),
              const SizedBox(height: 16),

              // Next Due -----------------------------------------
              FormBuilderDateTimePicker(
                name: 'nextDue',
                decoration: const InputDecoration(
                  labelText: 'Next Due (optional)',
                  border: OutlineInputBorder(),
                ),
                inputType: InputType.date,
              ),
              const SizedBox(height: 16),

              // Notes -------------------------------------------
              FormBuilderTextField(
                name: 'notes',
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),

              // Save Button --------------------------------------
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.saveAndValidate()) {
                    final v = _formKey.currentState!.value;

                    final record = HealthRecord(
                      id: uuid.v4(),
                      petId: v['petId'],
                      type: v['type'],
                      title: v['title'],
                      date: v['date'],
                      nextDue: v['nextDue'],
                      notes: v['notes'] ?? "",
                      photoPath: null,
                    );

                    ref
                        .read(healthControllerProvider.notifier)
                        .addRecord(record);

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
