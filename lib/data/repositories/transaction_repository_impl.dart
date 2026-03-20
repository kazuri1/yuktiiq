import 'package:isar/isar.dart';
import 'package:financial_app/data/models/transaction.dart';
import 'package:financial_app/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final Isar isar;

  TransactionRepositoryImpl(this.isar);

  @override
  Future<List<Transaction>> getAllTransactions() async {
    return await isar.transactions.where().findAll();
  }

  @override
  Future<List<Transaction>> getTransactionsForAccount(String accountUuid) async {
    return await isar.transactions
        .filter()
        .fromAccountUuidEqualTo(accountUuid)
        .or()
        .toAccountUuidEqualTo(accountUuid)
        .findAll();
  }

  @override
  Future<void> saveTransaction(Transaction transaction) async {
    await isar.writeTxn(() async {
      await isar.transactions.put(transaction);
    });
  }

  @override
  Future<void> deleteTransaction(String uuid) async {
    final transaction = await isar.transactions.filter().uuidEqualTo(uuid).findFirst();
    if (transaction != null) {
      await isar.writeTxn(() async {
        await isar.transactions.delete(transaction.id);
      });
    }
  }
}
