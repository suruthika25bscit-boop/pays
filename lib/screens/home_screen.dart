import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/balance_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/transaction_tile.dart';
import 'transactions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAddFundsDialog(BuildContext context, AppState state) {
    final controller = TextEditingController(text: '2000');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Add Funds', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Text('Top up your PaySafe wallet instantly from your linked bank.'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Amount (₹)',
                prefixIcon: Icon(Icons.currency_rupee_rounded),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [500, 1000, 2000, 5000]
                  .map(
                    (preset) => ActionChip(
                      label: Text('₹$preset'),
                      onPressed: () => controller.text = preset.toString(),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(controller.text.trim()) ?? 0;
                if (amount > 0) {
                  state.addFunds(amount);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added ${formatCurrency(amount)} to your wallet.')),
                  );
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Add Money'),
            ),
          ],
        ),
      ),
    );
  }

  void _showNotifications(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text('Notifications', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    state.markAllNotificationsRead();
                    Navigator.pop(ctx);
                  },
                  child: const Text('Mark all read'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...state.notifications.take(5).map(
                  (n) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: n.isRead
                          ? Colors.grey.withOpacity(0.15)
                          : AppColors.accent.withOpacity(0.15),
                      child: Icon(
                        Icons.notifications_outlined,
                        color: n.isRead ? Colors.grey : AppColors.accent,
                        size: 20,
                      ),
                    ),
                    title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    subtitle: Text(n.body, style: const TextStyle(fontSize: 12)),
                    trailing: Text(formatShortDate(n.time), style: const TextStyle(fontSize: 11)),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final recent = state.transactions.take(4).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary,
                child: const Text('SR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning,',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      MockData.userName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Stack(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => _showNotifications(context, state),
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                  if (state.unreadNotifications > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(
                          color: AppColors.danger,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          BalanceCard(
            balance: state.walletBalance,
            income: state.monthlyIncome,
            expense: state.monthlyExpense,
            hidden: state.hideBalance,
            accountLabel: MockData.accountNumber,
            onToggleVisibility: state.toggleBalanceVisibility,
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              QuickActionButton(
                icon: Icons.send_rounded,
                label: 'Send',
                color: AppColors.primaryLight,
                onTap: () => state.setTab(2),
              ),
              QuickActionButton(
                icon: Icons.call_received_rounded,
                label: 'Request',
                color: AppColors.accent,
                onTap: () => state.setTab(2),
              ),
              QuickActionButton(
                icon: Icons.add_rounded,
                label: 'Add Funds',
                color: const Color(0xFF7C3AED),
                onTap: () => _showAddFundsDialog(context, state),
              ),
              QuickActionButton(
                icon: Icons.credit_card_rounded,
                label: 'Cards',
                color: AppColors.warning,
                onTap: () => state.setTab(3),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Text(
            'Quick Send',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 82,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.contacts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final c = state.contacts[index];
                return InkWell(
                  onTap: () => state.setTab(2),
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 60,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: c.color,
                          child: Text(
                            c.initials,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          c.name.split(' ').first,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => state.setTab(1),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ...recent.map(
            (tx) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TransactionTile(
                item: tx,
                onTap: () => showTransactionReceipt(context, tx),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
