import 'package:flutter/material.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/transaction_tile.dart';

void showTransactionReceipt(BuildContext context, TransactionItem item) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: (item.isCredit ? AppColors.accent : AppColors.primaryLight).withOpacity(0.14),
            child: Icon(
              item.isCredit ? Icons.check_circle_rounded : Icons.receipt_long_rounded,
              color: item.isCredit ? AppColors.accent : AppColors.primaryLight,
              size: 30,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${item.isCredit ? '+' : '-'}${formatCurrency(item.amount)}',
            style: Theme.of(ctx).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(item.title, style: Theme.of(ctx).textTheme.titleMedium),
          const SizedBox(height: 18),
          _ReceiptRow(label: 'Status', value: item.status.name.toUpperCase()),
          _ReceiptRow(label: 'Category', value: item.category),
          _ReceiptRow(label: 'Note', value: item.subtitle),
          _ReceiptRow(label: 'Date', value: formatShortDate(item.date)),
          _ReceiptRow(label: 'Reference', value: item.reference),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(ctx),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReceiptRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _query = '';
  String _filter = 'All';
  static const _filters = ['All', 'Sent', 'Received', 'Bills', 'Top Up'];

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final filtered = state.transactions.where((tx) {
      final matchesQuery = _query.isEmpty ||
          tx.title.toLowerCase().contains(_query.toLowerCase()) ||
          tx.subtitle.toLowerCase().contains(_query.toLowerCase());
      if (!matchesQuery) return false;
      switch (_filter) {
        case 'Sent':
          return tx.type == TransactionType.sent;
        case 'Received':
          return tx.type == TransactionType.received;
        case 'Bills':
          return tx.type == TransactionType.bill;
        case 'Top Up':
          return tx.type == TransactionType.topUp;
        default:
          return true;
      }
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(
              'Activity',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.trim()),
              decoration: const InputDecoration(
                hintText: 'Search transactions...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final f = _filters[idx];
                return ChoiceChip(
                  label: Text(f),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No matching transactions found.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, idx) {
                      final tx = filtered[idx];
                      return TransactionTile(
                        item: tx,
                        onTap: () => showTransactionReceipt(context, tx),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
