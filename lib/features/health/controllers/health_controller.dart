import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/health_record.dart';
import '../repository/health_repository.dart';
import '../../../core/failure.dart';

class HealthState {
  final List<HealthRecord> records;
  final bool isLoading;
  final Failure? failure;

  HealthState({
    required this.records,
    this.isLoading = false,
    this.failure,
  });

  HealthState copyWith({
    List<HealthRecord>? records,
    bool? isLoading,
    Failure? failure,
  }) {
    return HealthState(
      records: records ?? this.records,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }
}

class HealthController extends StateNotifier<HealthState> {
  final HealthRepository repository;

  HealthController(this.repository) : super(HealthState(records: [])) {
    loadAll();
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true);
    final res = await repository.getAllRecords();
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (list) => state = state.copyWith(isLoading: false, records: list),
    );
  }

  Future<void> loadForPet(String petId) async {
    state = state.copyWith(isLoading: true);
    final res = await repository.getRecordsForPet(petId);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (list) => state = state.copyWith(isLoading: false, records: list),
    );
  }

  Future<void> addRecord(HealthRecord record) async {
    state = state.copyWith(isLoading: true);
    final res = await repository.addRecord(record);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (added) {
        final updated = [...state.records, added];
        state = state.copyWith(isLoading: false, records: updated);
      },
    );
  }

  Future<void> updateRecord(HealthRecord record) async {
    state = state.copyWith(isLoading: true);
    final res = await repository.updateRecord(record);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (updated) {
        final updatedList = state.records
            .map((r) => r.id == updated.id ? updated : r)
            .toList();
        state = state.copyWith(isLoading: false, records: updatedList);
      },
    );
  }

  Future<void> deleteRecord(String id) async {
    state = state.copyWith(isLoading: true);
    final res = await repository.deleteRecord(id);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (_) {
        final updated = state.records.where((r) => r.id != id).toList();
        state = state.copyWith(isLoading: false, records: updated);
      },
    );
  }
}
