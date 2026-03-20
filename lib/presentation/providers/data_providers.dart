import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:financial_app/data/models/account.dart';
import 'package:financial_app/data/models/transaction.dart';
import 'package:financial_app/data/models/loan.dart';
import 'package:financial_app/data/repositories/account_repository_impl.dart';
import 'package:financial_app/data/repositories/transaction_repository_impl.dart';
import 'package:financial_app/domain/repositories/account_repository.dart';
import 'package:financial_app/domain/repositories/transaction_repository.dart';
import 'package:financial_app/data/models/transaction_draft.dart';

import 'package:flutter/foundation.dart';
import 'package:financial_app/data/repositories/mock_repositories.dart';

final isarProvider = FutureProvider<Isar?>((ref) async {
  if (kIsWeb) return null;
  final dir = await getApplicationDocumentsDirectory();
  return await Isar.open(
    [AccountSchema, TransactionSchema, LoanSchema],
    directory: dir.path,
  );
});

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  if (kIsWeb) return MockAccountRepository();
  final isar = ref.watch(isarProvider).value;
  if (isar == null) throw Exception('Isar not initialized');
  return AccountRepositoryImpl(isar);
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  if (kIsWeb) return MockTransactionRepository();
  final isar = ref.watch(isarProvider).value;
  if (isar == null) throw Exception('Isar not initialized');
  return TransactionRepositoryImpl(isar);
});

final draftsProvider = StateNotifierProvider<DraftsNotifier, List<TransactionDraft>>((ref) {
  return DraftsNotifier();
});

class DraftsNotifier extends StateNotifier<List<TransactionDraft>> {
  DraftsNotifier() : super([]);

  void addDraft(TransactionDraft draft) {
    state = [...state, draft];
  }

  void removeDraft(TransactionDraft draft) {
    state = state.where((d) => d != draft).toList();
  }
}
