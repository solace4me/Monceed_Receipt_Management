import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/strings.dart';

/// Home: one summary card and two big buttons. Nothing else.
/// Figures are placeholders until the database lands in Step 2.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.comingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _SummaryCard(
                totalSpent: '₦0',
                receiptCount: 0,
                monthSpent: '₦0',
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _comingSoon(context),
                icon: const Icon(Icons.document_scanner, size: 28),
                label: const Text(AppStrings.scanReceipt),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => context.go(Routes.receipts),
                icon: const Icon(Icons.receipt_long, size: 28),
                label: const Text(AppStrings.myReceipts),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => _comingSoon(context),
                child: const Text(AppStrings.addByHand),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.totalSpent,
    required this.receiptCount,
    required this.monthSpent,
  });

  final String totalSpent;
  final int receiptCount;
  final String monthSpent;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.moneySpent, style: text.bodyLarge),
            const SizedBox(height: 4),
            Text(totalSpent, style: text.headlineMedium),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _Stat(
                    label: AppStrings.receiptsSaved,
                    value: '$receiptCount',
                  ),
                ),
                Expanded(
                  child: _Stat(label: AppStrings.thisMonth, value: monthSpent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: text.bodyMedium),
        Text(value, style: text.titleLarge),
      ],
    );
  }
}
