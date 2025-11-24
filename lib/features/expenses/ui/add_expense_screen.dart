import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../pets/providers/pet_providers.dart';
import '../providers/expense_providers.dart';
import '../models/expenses_model.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final petsState = ref.watch(petControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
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
                name: 'category',
                decoration: const InputDecoration(labelText: 'Category'),
                items: const [
                  DropdownMenuItem(value: 'Food', child: Text('Food')),
                  DropdownMenuItem(value: 'Vet', child: Text('Vet')),
                  DropdownMenuItem(value: 'Grooming', child: Text('Grooming')),
                  DropdownMenuItem(value: 'Supplies', child: Text('Supplies')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                validator: (v) => v == null ? 'Choose a category' : null,
              ),
              const SizedBox(height: 12),
              FormBuilderTextField(
                name: 'amount',
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              FormBuilderDateTimePicker(
                name: 'date',
                decoration: const InputDecoration(labelText: 'Date'),
                initialDate: DateTime.now(),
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
                    final exp = ExpenseModel(
                      id: Uuid().v4(),
                      petId: v['petId'],
                      category: v['category'],
                      amount: double.tryParse(v['amount'].toString()) ?? 0.0,
                      date: v['date'] ?? DateTime.now(),
                      notes: v['notes'] ?? '',
                    );
                    ref.read(expenseControllerProvider.notifier).add(exp);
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
