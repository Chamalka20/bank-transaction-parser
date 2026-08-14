import 'package:bank_transaction_parser/screens/transaction_details_screen.dart';
import 'package:bank_transaction_parser/utils/date_time_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/transaction_provider.dart';

class TransactionListScreen extends ConsumerWidget {
  const TransactionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Transactions'), centerTitle: true),
      body: transactions.isEmpty
          ? const Center(child: Text('No transactions found'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final transaction = transactions[index];

                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      child: Icon(
                        transaction.type.name == 'expense'
                            ? Icons.arrow_upward
                            : Icons.arrow_downward,
                      ),
                    ),
                    title: Text(
                      transaction.merchant,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            transaction.type.name == 'expense'
                                ? 'Expense'
                                : 'Income',
                          ),
                          const SizedBox(height: 4),
                          Text(transaction.category),
                          const SizedBox(height: 4),
                          Text(
                            DateTimeUtils.formatDateTime(transaction.dateTime),
                          ),
                        ],
                      ),
                    ),
                    trailing: Text(
                      'LKR ${transaction.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: transaction.type.name == 'expense'
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TransactionDetailsScreen(transactionIndex: index),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
