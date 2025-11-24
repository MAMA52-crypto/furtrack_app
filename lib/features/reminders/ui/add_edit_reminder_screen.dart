import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/reminder_model.dart';
import '../providers/reminder_providers.dart';

class AddEditReminderScreen extends ConsumerStatefulWidget {
  final ReminderModel? initial;
  final String? initialPetId;
  const AddEditReminderScreen({super.key, this.initial, this.initialPetId});

  @override
  ConsumerState<AddEditReminderScreen> createState() => _AddEditReminderScreenState();
}

class _AddEditReminderScreenState extends ConsumerState<AddEditReminderScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final init = widget.initial;
    return Scaffold(
      appBar: AppBar(title: Text(init == null ? 'Add Reminder' : 'Edit Reminder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          initialValue: {
            'petId': init?.petId ?? widget.initialPetId ?? '',
            'title': init?.title ?? '',
            'dueDate': init?.dueDate ?? DateTime.now(),
            'isEnabled': init?.isEnabled ?? true,
          },
          child: ListView(
            children: [
              FormBuilderTextField(name: 'petId', decoration: const InputDecoration(labelText: 'Pet ID'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
              const SizedBox(height: 12),
              FormBuilderTextField(name: 'title', decoration: const InputDecoration(labelText: 'Title'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
              const SizedBox(height: 12),
              FormBuilderDateTimePicker(name: 'dueDate', decoration: const InputDecoration(labelText: 'Due Date'), initialDate: DateTime.now(), inputType: InputType.both),
              const SizedBox(height: 12),
              FormBuilderSwitch(name: 'isEnabled', title: const Text('Enabled')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.saveAndValidate()) {
                    final v = _formKey.currentState!.value;
                    if (init == null) {
                      final r = ReminderModel(
                        id: const Uuid().v4(),
                        petId: v['petId'],
                        healthRecordId: '',
                        title: v['title'],
                        dueDate: v['dueDate'],
                        isEnabled: v['isEnabled'] ?? true,
                      );
                      await ref.read(reminderControllerProvider.notifier).add(r);
                    } else {
                      final updated = init.copyWith(
                        petId: v['petId'],
                        title: v['title'],
                        dueDate: v['dueDate'],
                        isEnabled: v['isEnabled'] ?? true,
                      );
                      await ref.read(reminderControllerProvider.notifier).update(updated);
                    }
                    Navigator.pop(context);
                  }
                },
                child: const Text('Save'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
