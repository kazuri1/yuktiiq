import 'package:financial_app/data/models/transaction_draft.dart';

class SmsParser {
  static TransactionDraft? parse(String message) {
    // Current time for the draft
    final timestamp = DateTime.now();
    // Basic regex for Indian bank SMS patterns
    // Example: "Spent Rs.500 on Swiggy via HDFC Bank"
    final amountRegex = RegExp(r'(?:Rs\.?|INR|₹)\s?(\d+(?:\.\d+)?)', caseSensitive: false);
    final merchantRegex = RegExp(r'at\s+([a-zA-Z0-9\s]+?)\s+on|on\s+([a-zA-Z0-9\s]+?)\s+via', caseSensitive: false);
    
    final amountMatch = amountRegex.firstMatch(message);
    if (amountMatch == null) return null;

    final amount = double.tryParse(amountMatch.group(1) ?? '0') ?? 0.0;
    
    // Fallback merchant extraction
    String merchant = "Unknown Merchant";
    final merchantMatch = merchantRegex.firstMatch(message);
    if (merchantMatch != null) {
      merchant = merchantMatch.group(1) ?? merchantMatch.group(2) ?? merchant;
    }

    return TransactionDraft(
      amount: amount,
      merchant: merchant.trim(),
      bank: "Detected Bank", // This would be refined by looking at the sender ID
      date: timestamp,
    );
  }
}
