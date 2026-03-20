import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:financial_app/presentation/providers/data_providers.dart';
import 'package:financial_app/data/models/account.dart';
import 'package:financial_app/data/models/transaction.dart';

final accountsListProvider = FutureProvider<List<Account>>((ref) async {
  final repo = ref.watch(accountRepositoryProvider);
  return await repo.getAllAccounts();
});

final totalBalanceProvider = Provider<double>((ref) {
  final accounts = ref.watch(accountsListProvider).value ?? [];
  return accounts.fold(0.0, (sum, item) => sum + item.balance);
});

final transactionsListProvider = FutureProvider<List<Transaction>>((ref) async {
  final repo = ref.watch(transactionRepositoryProvider);
  return await repo.getAllTransactions();
});

// For initial testing, we'll just sum all transactions. 
// In a real app, this would be filtered by date.
final monthlySummaryProvider = Provider<({double income, double expense})>((ref) {
  final transactions = ref.watch(transactionsListProvider).value ?? [];
  double income = 0;
  double expense = 0;
  
  for (var tx in transactions) {
    if (tx.amount > 0) {
      income += tx.amount;
    } else {
      expense += tx.amount.abs();
    }
  }
  
  return (income: income, expense: expense);
});
