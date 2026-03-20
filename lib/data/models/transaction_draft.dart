class TransactionDraft {
  final double amount;
  final String merchant;
  final String bank;
  final DateTime date;
  final String? type; // e.g., 'debit' or 'credit'

  TransactionDraft({
    required this.amount,
    required this.merchant,
    required this.bank,
    required this.date,
    this.type,
  });
}
