import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:financial_app/presentation/providers/data_providers.dart';
import 'package:financial_app/presentation/providers/summary_providers.dart';
import 'package:financial_app/data/models/transaction.dart';
import 'package:financial_app/data/models/transaction_draft.dart';
import 'package:uuid/uuid.dart';

class TransactionDraftsPage extends ConsumerWidget {
  const TransactionDraftsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drafts = ref.watch(draftsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Smart Detections'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: drafts.isEmpty
          ? const Center(child: Text('No new transactions detected.'))
          : ListView.builder(
              itemCount: drafts.length,
              itemBuilder: (context, index) {
                final draft = drafts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text('${draft.merchant}'),
                    subtitle: Text('${draft.bank} • ${draft.amount.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.check_circle_outline, color: Colors.green),
                      onPressed: () => _confirmDraft(context, ref, draft),
                    ),
                    onLongPress: () => ref.read(draftsProvider.notifier).removeDraft(draft),
                  ),
                );
              },
            ),
    );
  }

  void _confirmDraft(BuildContext context, WidgetRef ref, TransactionDraft draft) {
    final accounts = ref.watch(accountsListProvider).value ?? [];
    if (accounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add an account first.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Confirm Transaction', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const Text('Select Account:'),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: accounts.length,
                  itemBuilder: (context, index) {
                    final account = accounts[index];
                    return ListTile(
                      title: Text(account.name),
                      onTap: () async {
                        final repository = ref.read(transactionRepositoryProvider);
                        final newTransaction = Transaction()
                          ..uuid = const Uuid().v4()
                          ..accountUuid = account.uuid
                          ..amount = draft.amount
                          ..merchant = draft.merchant
                          ..timestamp = draft.date
                          ..category = "Uncategorized"
                          ..isReconciled = true;

                        await repository.saveTransaction(newTransaction);
                        ref.read(draftsProvider.notifier).removeDraft(draft);
                        if (context.mounted) Navigator.pop(context);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Transaction saved!')),
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
