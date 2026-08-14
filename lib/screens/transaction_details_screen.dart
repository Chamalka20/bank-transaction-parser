import 'package:bank_transaction_parser/providers/transaction_provider.dart';
import 'package:bank_transaction_parser/utils/date_time_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';

class TransactionDetailsScreen extends ConsumerWidget {
  final int transactionIndex;

  const TransactionDetailsScreen({super.key, required this.transactionIndex});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionProvider);

    final transaction = transactions[transactionIndex];

    final bool isIncome = transaction.type == TransactionType.income;

    return Scaffold(
      appBar: AppBar(title: const Text('Transaction Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Amount Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      child: Icon(
                        isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                        size: 32,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      '${isIncome ? '+' : '-'} Rs. ${transaction.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: isIncome ? Colors.green : Colors.red,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      isIncome ? 'Income' : 'Expense',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Transaction Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Transaction Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    _DetailRow(
                      icon: Icons.store,
                      title: 'Merchant',
                      value: transaction.merchant,
                    ),

                    const Divider(),

                    _DetailRow(
                      icon: Icons.category,
                      title: 'Category',
                      value: transaction.category,
                    ),

                    const Divider(),

                    _DetailRow(
                      icon: Icons.account_balance_wallet,
                      title: 'Account',
                      value: transaction.accountReference,
                    ),

                    const Divider(),

                    _DetailRow(
                      icon: Icons.calendar_today,
                      title: 'Date',
                      value: DateTimeUtils.formatDate(transaction.dateTime),
                    ),

                    const Divider(),

                    _DetailRow(
                      icon: Icons.access_time,
                      title: 'Time',
                      value: DateTimeUtils.formatTime(transaction.dateTime),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Original SMS
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Original SMS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      transaction.originalSms,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          const SizedBox(width: 12),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
        ],
      ),
    );
  }
}
