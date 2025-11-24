import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expenses_model.dart';
import '../repository/expense_repository.dart';
import '../../../../../core/failure.dart';

class ExpenseState {
  final List<ExpenseModel> expenses;
  final bool isLoading;
  final Failure? failure;

  ExpenseState({
    required this.expenses,
    this.isLoading = false,
    this.failure,
  });

  ExpenseState copyWith({
    List<ExpenseModel>? expenses,
    bool? isLoading,
    Failure? failure,
  }) {
    return ExpenseState(
      expenses: expenses ?? this.expenses,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }
}

class ExpenseController extends StateNotifier<ExpenseState> {
  final ExpenseRepository repo;

  ExpenseController(this.repo) : super(ExpenseState(expenses: [])) {
    loadAll();
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true);
    final res = await repo.getAll();
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (list) => state = state.copyWith(isLoading: false, expenses: list),
    );
  }

  Future<void> add(ExpenseModel expense) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.add(expense);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (e) => state = state.copyWith(
        isLoading: false,
        expenses: [...state.expenses, e],
      ),
    );
  }

  Future<void> update(ExpenseModel expense) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.update(expense);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (updated) {
        final newList = state.expenses
            .map((e) => e.id == updated.id ? updated : e)
            .toList();
        state = state.copyWith(isLoading: false, expenses: newList);
      },
    );
  }

  Future<void> delete(String id) async {
    state = state.copyWith(isLoading: true);
    final res = await repo.delete(id);
    res.fold(
      (f) => state = state.copyWith(isLoading: false, failure: f),
      (_) {
        state = state.copyWith(
          isLoading: false,
          expenses: state.expenses.where((e) => e.id != id).toList(),
        );
      },
    );
  }
}
