import 'package:isar/isar.dart';

part 'loan.g.dart';

@collection
class Loan {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String name;
  late String associatedAccountUuid; // The account where EMI is deducted

  late double totalPrincipal;
  late double remainingPrincipal;
  late double annualInterestRate;
  late int tenureMonths;
  
  late DateTime startDate;
  DateTime? nextEmiDate;
  
  late double emiAmount;
}
