import 'package:isar/isar.dart';

part 'account.g.dart';

enum AccountType { bank, cash, savings, creditCard, loan }

@collection
class Account {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String name;

  @Enumerated(EnumType.name)
  late AccountType type;

  late String currency;

  late double balance;

  DateTime? lastSyncedAt;
}
