import 'package:financial_app/data/models/account.dart';

abstract class AccountRepository {
  Future<List<Account>> getAllAccounts();
  Future<Account?> getAccountByUuid(String uuid);
  Future<void> saveAccount(Account account);
  Future<void> deleteAccount(String uuid);
  Future<void> updateBalance(String uuid, double newBalance);
}
