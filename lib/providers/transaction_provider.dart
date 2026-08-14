import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/sample_sms.dart';
import '../models/transaction_model.dart';
import '../services/sms_parser_service.dart';

final transactionProvider =
    NotifierProvider<TransactionNotifier, List<TransactionModel>>(
      TransactionNotifier.new,
    );

class TransactionNotifier extends Notifier<List<TransactionModel>> {
  final SmsParserService _parserService = SmsParserService();

  @override
  List<TransactionModel> build() {
    return _loadTransactions();
  }

  List<TransactionModel> _loadTransactions() {
    return sampleSmsMessages.map((sms) => _parserService.parse(sms)).toList();
  }

  void updateCategory(int index, String category) {
    if (index < 0 || index >= state.length) {
      return;
    }

    final updatedTransaction = state[index].copyWith(category: category);

    final updatedTransactions = [...state];
    updatedTransactions[index] = updatedTransaction;

    state = updatedTransactions;
  }
}
