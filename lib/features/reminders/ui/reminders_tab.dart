import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/reminder_providers.dart';
import 'add_edit_reminder_screen.dart';
import 'reminder_detail_screen.dart';

class RemindersTab extends ConsumerWidget {
  const RemindersTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(reminderControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.reminders.isEmpty
              ? const Center(child: Text('No reminders set'))
              : ListView.builder(
                  itemCount: state.reminders.length,
                  itemBuilder: (context, i) {
                    final r = state.reminders[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(r.title),
                        subtitle: Text("${r.dueDate.toLocal().toString().split(' ')[0]} — Pet: ${r.petId}"),
                        trailing: Switch(
                          value: r.isEnabled,
                          onChanged: (v) {
                            final updated = r.copyWith(isEnabled: v);
                            ref.read(reminderControllerProvider.notifier).update(updated);
                          },
                        ),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReminderDetailScreen(reminder: r))),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditReminderScreen())),
      ),
    );
  }
}
