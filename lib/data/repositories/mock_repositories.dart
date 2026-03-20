import 'package:financial_app/domain/repositories/account_repository.dart';
import 'package:financial_app/domain/repositories/transaction_repository.dart';
import 'package:financial_app/data/models/account.dart';
import 'package:financial_app/data/models/transaction.dart';

class MockAccountRepository implements AccountRepository {
  final List<Account> _accounts = [
    Account()
      ..uuid = '1'
      ..name = 'HDFC Bank'
      ..balance = 45000.0
      ..type = AccountType.bank
      ..currency = 'INR',
    Account()
      ..uuid = '2'
      ..name = 'Cash'
      ..balance = 2500.0
      ..type = AccountType.cash
      ..currency = 'INR',
  ];

  @override
  Future<List<Account>> getAllAccounts() async => _accounts;

  @override
  Future<void> saveAccount(Account account) async {
    _accounts.add(account);
  }

  @override
  Future<Account?> getAccountByUuid(String uuid) async {
    return _accounts.firstWhere((a) => a.uuid == uuid);
  }

  @override
  Future<void> deleteAccount(String uuid) async {
    _accounts.removeWhere((a) => a.uuid == uuid);
  }

  @override
  Future<void> updateBalance(String uuid, double newBalance) async {
    final idx = _accounts.indexWhere((a) => a.uuid == uuid);
    if (idx != -1) {
      _accounts[idx].balance = newBalance;
    }
  }
}

class MockTransactionRepository implements TransactionRepository {
  final List<Transaction> _transactions = [];

  @override
  Future<List<Transaction>> getAllTransactions() async => _transactions;

  @override
  Future<List<Transaction>> getTransactionsForAccount(String accountUuid) async {
    return _transactions.where((t) => t.accountUuid == accountUuid).toList();
  }

  @override
  Future<List<Transaction>> getTransactionsByAccount(String accountUuid) async {
    return _transactions.where((t) => t.accountUuid == accountUuid).toList();
  }

  @override
  Future<void> saveTransaction(Transaction transaction) async {
    _transactions.add(transaction);
  }

  @override
  Future<void> deleteTransaction(String uuid) async {
    _transactions.removeWhere((t) => t.uuid == uuid);
  }
}
