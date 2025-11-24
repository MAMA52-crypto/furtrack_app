import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expenses_model.dart';
import '../providers/expense_providers.dart';
import '../../pets/providers/pet_providers.dart';

class EditExpenseScreen extends ConsumerStatefulWidget {
  final ExpenseModel expense;
  const EditExpenseScreen({super.key, required this.expense});

  @override
  ConsumerState<EditExpenseScreen> createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends ConsumerState<EditExpenseScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final petsState = ref.watch(petControllerProvider);
    final e = widget.expense;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          initialValue: {
            'petId': e.petId,
            'category': e.category,
            'amount': e.amount.toString(),
            'date': e.date,
            'notes': e.notes,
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
              ),
              const SizedBox(height: 12),
              FormBuilderDateTimePicker(
                name: 'date',
                decoration: const InputDecoration(labelText: 'Date'),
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
                    final updated = e.copyWith(
                      petId: v['petId'],
                      category: v['category'],
                      amount: double.tryParse(v['amount'].toString()) ?? e.amount,
                      date: v['date'] ?? e.date,
                      notes: v['notes'] ?? e.notes,
                    );
                    ref.read(expenseControllerProvider.notifier).update(updated);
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
