import 'package:bank_transaction_parser/models/transaction_model.dart';

class SmsParserService {
  TransactionModel parse(String sms) {
    final amount = _extractAmount(sms);
    final type = _extractTransactionType(sms);
    final accountReference = _extractAccountReference(sms);
    final merchant = _extractMerchant(sms);
    final dateTime = _extractDateTime(sms);

    return TransactionModel(
      amount: amount,
      type: type,
      accountReference: accountReference,
      merchant: merchant,
      dateTime: dateTime,
      category: 'Other',
      originalSms: sms,
    );
  }

  double _extractAmount(String sms) {
    final regex = RegExp(r'LKR\s*([\d,]+(?:\.\d{1,2})?)', caseSensitive: false);

    final match = regex.firstMatch(sms);

    if (match == null) {
      throw FormatException('Amount not found');
    }

    final amountString = match.group(1)!.replaceAll(',', '');

    return double.parse(amountString);
  }

  TransactionType _extractTransactionType(String sms) {
    final lowerSms = sms.toLowerCase();

    if (lowerSms.contains('debited')) {
      return TransactionType.expense;
    }

    if (lowerSms.contains('credited')) {
      return TransactionType.income;
    }

    throw FormatException('Transaction type not found');
  }

  String _extractAccountReference(String sms) {
    final regex = RegExp(r'AC\s+(\*+\d+)', caseSensitive: false);

    final match = regex.firstMatch(sms);

    if (match == null) {
      throw FormatException('Account reference not found');
    }

    return match.group(1)!;
  }

  String _extractMerchant(String sms) {
    final regex = RegExp(
      r'via\s+POS\s+at\s+(.+?)\s+\d+\s*(?:\n|$)',
      caseSensitive: false,
    );

    final match = regex.firstMatch(sms);

    if (match == null) {
      throw FormatException('Merchant not found');
    }

    return match.group(1)!.trim();
  }

  DateTime _extractDateTime(String sms) {
    final regex = RegExp(r'(\d{2}/\d{2}/\d{4})\s+(\d{2}:\d{2}:\d{2})');

    final match = regex.firstMatch(sms);

    if (match == null) {
      throw FormatException('Date and time not found');
    }

    final dateParts = match.group(1)!.split('/');
    final timeParts = match.group(2)!.split(':');

    final day = int.parse(dateParts[0]);
    final month = int.parse(dateParts[1]);
    final year = int.parse(dateParts[2]);

    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    final second = int.parse(timeParts[2]);

    return DateTime(year, month, day, hour, minute, second);
  }
}
