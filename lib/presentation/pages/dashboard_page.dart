import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:financial_app/presentation/providers/data_providers.dart';
import 'package:financial_app/presentation/providers/summary_providers.dart';
import 'package:financial_app/presentation/pages/add_account_page.dart';
import 'package:financial_app/presentation/pages/transaction_drafts_page.dart';
import 'package:financial_app/core/theme/app_theme.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isarAsync = ref.watch(isarProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        // AppBar using default AppTheme (transparent/background)
      ),
      body: isarAsync.when(
        data: (isar) => const DashboardContent(),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const AddAccountPage()),
          );
        },
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.primaryForeground,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DashboardContent extends ConsumerWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalBalance = ref.watch(totalBalanceProvider);
    final summary = ref.watch(monthlySummaryProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Balance',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.mutedForeground,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            '₹${totalBalance.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              _buildSummaryCard(context, 'Monthly Income', '₹${summary.income.toStringAsFixed(0)}'),
              const SizedBox(width: 16),
              _buildSummaryCard(context, 'Monthly Expenses', '₹${summary.expense.toStringAsFixed(0)}', isNegative: true),
            ],
          ),
          const SizedBox(height: 32),
          const SmartDetectionCard(),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Connected Accounts',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All', style: TextStyle(color: AppTheme.mutedForeground)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const AccountsList(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, String amount, {bool isNegative = false}) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.mutedForeground,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                amount,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isNegative ? Colors.redAccent.shade100 : Colors.greenAccent.shade100,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountsList extends ConsumerWidget {
  const AccountsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(accountsListProvider);

    return accountsAsync.when(
      data: (accounts) {
        if (accounts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text(
                'No accounts linked yet.',
                style: TextStyle(color: AppTheme.mutedForeground),
              ),
            ),
          );
        }
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: accounts.length,
          separatorBuilder: (c, i) => const Divider(color: AppTheme.border, height: 1),
          itemBuilder: (c, i) {
            final acc = accounts[i];
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.account_balance_wallet_outlined, size: 20, color: AppTheme.foreground),
              ),
              title: Text(acc.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                acc.type.name.toUpperCase(),
                style: const TextStyle(fontSize: 10, color: AppTheme.mutedForeground, letterSpacing: 1),
              ),
              trailing: Text(
                '₹${acc.balance.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Text('Error loading accounts: $e'),
    );
  }
}

class SmartDetectionCard extends ConsumerWidget {
  const SmartDetectionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drafts = ref.watch(draftsProvider);
    if (drafts.isEmpty) return const SizedBox.shrink();

    return Card(
      color: AppTheme.secondary,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const TransactionDraftsPage()),
          );
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.auto_awesome, color: AppTheme.primaryForeground, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${drafts.length} New Transactions',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const Text(
                      'Automated detection from SMS',
                      style: TextStyle(color: AppTheme.mutedForeground, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppTheme.mutedForeground),
            ],
          ),
        ),
      ),
    );
  }
}
