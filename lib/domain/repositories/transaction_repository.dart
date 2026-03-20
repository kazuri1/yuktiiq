import 'package:financial_app/data/models/transaction.dart';

abstract class TransactionRepository {
  Future<List<Transaction>> getAllTransactions();
  Future<List<Transaction>> getTransactionsForAccount(String accountUuid);
  Future<void> saveTransaction(Transaction transaction);
  Future<void> deleteTransaction(String uuid);
}
