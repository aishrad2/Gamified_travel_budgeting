import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import 'user_provider.dart';
import '../services/storage_service.dart';

class ExpenseNotifier extends StateNotifier<List<Expense>> {
  final Ref ref;
  ExpenseNotifier(this.ref) : super(StorageService.getExpenseBox().values.toList());

  void addExpense(Expense expense) {
    state = [...state, expense];
    StorageService.getExpenseBox().put(expense.id, expense);
    // Reward XP for logging
    ref.read(userProvider.notifier).updateXP(10);
  }

  void removeExpense(String id) {
    state = state.where((e) => e.id != id).toList();
    StorageService.getExpenseBox().delete(id);
  }
}

final expensesProvider = StateNotifierProvider<ExpenseNotifier, List<Expense>>((ref) {
  return ExpenseNotifier(ref);
});
