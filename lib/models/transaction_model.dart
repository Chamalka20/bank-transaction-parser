enum TransactionType { expense, income }

class TransactionModel {
  final double amount;
  final TransactionType type;
  final String accountReference;
  final String merchant;
  final DateTime dateTime;
  String category;
  final String originalSms;

  TransactionModel({
    required this.amount,
    required this.type,
    required this.accountReference,
    required this.merchant,
    required this.dateTime,
    required this.category,
    required this.originalSms,
  });

  TransactionModel copyWith({
    double? amount,
    TransactionType? type,
    String? accountReference,
    String? merchant,
    DateTime? dateTime,
    String? category,
    String? originalSms,
  }) {
    return TransactionModel(
      amount: amount ?? this.amount,
      type: type ?? this.type,
      accountReference: accountReference ?? this.accountReference,
      merchant: merchant ?? this.merchant,
      dateTime: dateTime ?? this.dateTime,
      category: category ?? this.category,
      originalSms: originalSms ?? this.originalSms,
    );
  }
}
