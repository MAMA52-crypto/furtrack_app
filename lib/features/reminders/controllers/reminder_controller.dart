import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import '../../../core/failure.dart';
import '../../../core/notification_service.dart';
import '../models/reminder_model.dart';
import '../repository/reminder_repository.dart';

class ReminderState {
  final List<ReminderModel> reminders;
  final bool isLoading;
  final Failure? failure;

  ReminderState({required this.reminders, this.isLoading = false, this.failure});

  ReminderState copyWith({List<ReminderModel>? reminders, bool? isLoading, Failure? failure}) {
    return ReminderState(
      reminders: reminders ?? this.reminders,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }
}

class ReminderController extends StateNotifier<ReminderState> {
  final ReminderRepository repo;

  ReminderController(this.repo) : super(ReminderState(reminders: [])) {
    loadAll();
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true);
    final res = await repo.getAll();
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (list) => state = state.copyWith(isLoading: false, reminders: list),
    );
  }

  Future<void> add(ReminderModel r) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.add(r);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (added) async {
        state = state.copyWith(isLoading: false, reminders: [...state.reminders, added]);
        // schedule notification if enabled
        if (added.isEnabled) {
          final int notifId = added.id.hashCode & 0x7fffffff;
          await NotificationService().scheduleNotification(
            id: notifId,
            title: added.title,
            body: "Reminder for ${added.title}",
            scheduledDate: added.dueDate,
          );
        }
      },
    );
  }

  Future<void> update(ReminderModel r) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.update(r);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (updated) async {
        final newList = state.reminders.map((e) => e.id == updated.id ? updated : e).toList();
        state = state.copyWith(isLoading: false, reminders: newList);
        final int notifId = updated.id.hashCode & 0x7fffffff;
        if (updated.isEnabled) {
          await NotificationService().scheduleNotification(
            id: notifId,
            title: updated.title,
            body: "Reminder for ${updated.title}",
            scheduledDate: updated.dueDate,
          );
        } else {
          await NotificationService().cancel(notifId);
        }
      },
    );
  }

  Future<void> delete(String id) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.delete(id);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (_) async {
        state = state.copyWith(isLoading: false, reminders: state.reminders.where((e) => e.id != id).toList());
        final int notifId = id.hashCode & 0x7fffffff;
        await NotificationService().cancel(notifId);
      },
    );
  }
}
