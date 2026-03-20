import 'package:isar/isar.dart';

part 'transaction.g.dart';

@collection
class Transaction {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String fromAccountUuid; // from account (e.g. Bank)
  late String toAccountUuid;   // to account (e.g. Merchant or Transfer)
  
  // Convenient fields for UI
  late String merchant;
  late String category;
  late String accountUuid; // The UUID of the primary account
  
  late double amount;
  late DateTime timestamp;
  
  String? note;
  List<String>? tags;
  
  bool isReconciled = false;
}
