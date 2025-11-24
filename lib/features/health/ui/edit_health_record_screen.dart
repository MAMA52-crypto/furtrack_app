import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/health_record.dart';
import '../providers/health_providers.dart';
import '../../pets/providers/pet_providers.dart';

class EditHealthRecordScreen extends ConsumerStatefulWidget {
  final HealthRecord record;
  const EditHealthRecordScreen({super.key, required this.record});

  @override
  ConsumerState<EditHealthRecordScreen> createState() => _EditHealthRecordScreenState();
}

class _EditHealthRecordScreenState extends ConsumerState<EditHealthRecordScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final petsState = ref.watch(petControllerProvider);
    final r = widget.record;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Health Record')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          initialValue: {
            'petId': r.petId,
            'type': r.type,
            'title': r.title,
            'date': r.date,
            'nextDue': r.nextDue,
            'notes': r.notes,
          },
          child: ListView(
            children: [
              FormBuilderDropdown<String>(
                name: 'petId',
                decoration: const InputDecoration(labelText: 'Pet'),
                items: petsState.pets
                    .map((p) => DropdownMenuItem(value: p.id, child: Text(p.name)))
                    .toList(),
                validator: (v) => v == null ? 'Choose a pet' : null,
              ),
              const SizedBox(height: 12),
              FormBuilderDropdown<String>(
                name: 'type',
                decoration: const InputDecoration(labelText: 'Record Type'),
                items: const [
                  DropdownMenuItem(value: 'Vaccine', child: Text('Vaccine')),
                  DropdownMenuItem(value: 'Checkup', child: Text('Checkup')),
                  DropdownMenuItem(value: 'Medication', child: Text('Medication')),
                  DropdownMenuItem(value: 'Deworming', child: Text('Deworming')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                validator: (v) => v == null ? 'Choose a type' : null,
              ),
              const SizedBox(height: 12),
              FormBuilderTextField(
                name: 'title',
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              FormBuilderDateTimePicker(
                name: 'date',
                decoration: const InputDecoration(labelText: 'Date'),
                inputType: InputType.date,
              ),
              const SizedBox(height: 12),
              FormBuilderDateTimePicker(
                name: 'nextDue',
                decoration: const InputDecoration(labelText: 'Next Due (optional)'),
                inputType: InputType.date,
              ),
              const SizedBox(height: 12),
              FormBuilderTextField(
                name: 'notes',
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.saveAndValidate()) {
                    final v = _formKey.currentState!.value;
                    final updated = r.copyWith(
                      petId: v['petId'],
                      type: v['type'],
                      title: v['title'],
                      date: v['date'],
                      nextDue: v['nextDue'],
                      notes: v['notes'],
                    );
                    ref.read(healthControllerProvider.notifier).updateRecord(updated);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
