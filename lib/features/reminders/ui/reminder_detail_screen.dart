import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/reminder_model.dart';
import '../providers/reminder_providers.dart';
import 'add_edit_reminder_screen.dart';

class ReminderDetailScreen extends ConsumerWidget {
  final ReminderModel reminder;
  const ReminderDetailScreen({super.key, required this.reminder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Reminder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(reminder.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('Pet ID: ${reminder.petId}'),
            const SizedBox(height: 8),
            Text('Due: ${reminder.dueDate.toLocal()}'),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddEditReminderScreen(initial: reminder))),
                  child: const Text('Edit'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () async {
                    await ref.read(reminderControllerProvider.notifier).delete(reminder.id);
                    Navigator.pop(context);
                  },
                  child: const Text('Delete'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
