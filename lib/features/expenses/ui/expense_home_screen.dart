import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/expense_providers.dart';
import 'add_expense_screen.dart';
import 'edit_expense_screen.dart';

class ExpenseHomeScreen extends ConsumerWidget {
  const ExpenseHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(expenseControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Expenses"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.expenses.isEmpty
              ? const Center(
                  child: Text(
                    "No expenses added yet",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: state.expenses.length,
                  itemBuilder: (context, index) {
                    final e = state.expenses[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text("${e.category} - ₱${e.amount}"),
                        subtitle: Text(
                            "${e.date.toLocal().toString().split(' ')[0]}\n${e.notes}"),
                        isThreeLine: true,

                        trailing: PopupMenuButton(
                          onSelected: (value) {
                            if (value == "edit") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditExpenseScreen(expense: e),
                                ),
                              );
                            } else if (value == "delete") {
                              ref
                                  .read(expenseControllerProvider.notifier)
                                  .delete(e.id);
                            }
                          },
                          itemBuilder: (_) => [
                            const PopupMenuItem(
                              value: "edit",
                              child: Text("Edit"),
                            ),
                            const PopupMenuItem(
                              value: "delete",
                              child: Text("Delete"),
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

