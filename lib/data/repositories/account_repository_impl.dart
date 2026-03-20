import 'package:isar/isar.dart';
import 'package:financial_app/data/models/account.dart';
import 'package:financial_app/domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  final Isar isar;

  AccountRepositoryImpl(this.isar);

  @override
  Future<List<Account>> getAllAccounts() async {
    return await isar.accounts.where().findAll();
  }

  @override
  Future<Account?> getAccountByUuid(String uuid) async {
    return await isar.accounts.filter().uuidEqualTo(uuid).findFirst();
  }

  @override
  Future<void> saveAccount(Account account) async {
    await isar.writeTxn(() async {
      await isar.accounts.put(account);
    });
  }

  @override
  Future<void> deleteAccount(String uuid) async {
    final account = await getAccountByUuid(uuid);
    if (account != null) {
      await isar.writeTxn(() async {
        await isar.accounts.delete(account.id);
      });
    }
  }

  @override
  Future<void> updateBalance(String uuid, double newBalance) async {
    final account = await getAccountByUuid(uuid);
    if (account != null) {
      account.balance = newBalance;
      await saveAccount(account);
    }
  }
}
