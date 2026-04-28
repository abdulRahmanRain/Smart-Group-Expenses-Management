import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../utils/mock_data.dart';

final expensesProvider = StateNotifierProvider<ExpensesNotifier, List<ExpenseModel>>((ref) {
  return ExpensesNotifier();
});

final pendingApprovalsProvider = Provider<List<ExpenseModel>>((ref) {
  final expenses = ref.watch(expensesProvider);
  return expenses.where((e) => e.status == ExpenseStatus.pending).toList();
});

class ExpensesNotifier extends StateNotifier<List<ExpenseModel>> {
  ExpensesNotifier() : super(demoExpenses);

  void addExpense(ExpenseModel expense) {
    state = [...state, expense];
  }

  void approveExpense(String expenseId, String userId) {
    final index = state.indexWhere((e) => e.id == expenseId);
    if (index != -1) {
      final expense = state[index];
      final approvals = [...expense.approvals, userId];
      final newExpense = expense.copyWith(approvals: approvals);

      // Auto-lock if all members approved (mock logic)
      if (approvals.length >= 3) {
        state = [
          for (final e in state)
            e.id == expenseId ? newExpense.copyWith(status: ExpenseStatus.locked) : e
        ];
      } else {
        state = [
          for (final e in state)
            e.id == expenseId ? newExpense : e
        ];
      }
    }
  }
}

extension ExpenseModelCopyWith on ExpenseModel {
  ExpenseModel copyWith({
    ExpenseStatus? status,
    List<String>? approvals,
    List<String>? disputes,
    String? receiptImage,
  }) {
    return ExpenseModel(
      id: id,
      groupId: groupId,
      amount: amount,
      merchant: merchant,
      date: date,
      type: type,
      status: status ?? this.status,
      createdBy: createdBy,
      splits: splits,
      receiptImage: receiptImage ?? this.receiptImage,
      approvals: approvals ?? this.approvals,
      disputes: disputes ?? this.disputes,
      createdAt: createdAt,
    );
  }
}