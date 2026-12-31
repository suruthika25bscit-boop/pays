import 'package:flutter/material.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'payment_safety_checklist_screen.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  int _mode = 0; // 0 = Send, 1 = Request
  PayContact? _selectedContact;
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _submit(AppState state) {
    final contact = _selectedContact ?? state.contacts.first;
    final amount = double.tryParse(_amountController.text.trim()) ?? 0;
    final note = _noteController.text.trim();

    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount.')),
      );
      return;
    }

    if (_mode == 0) {
      final ok = state.sendMoney(contact: contact, amount: amount, note: note);
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Insufficient wallet balance.')),
        );
        return;
      }
      _amountController.clear();
      _noteController.clear();
      _showConfirmation(contact.name, amount, isSend: true);
    } else {
      state.requestMoney(contact: contact, amount: amount, note: note);
      _amountController.clear();
      _noteController.clear();
      _showConfirmation(contact.name, amount, isSend: false);
    }
  }

  void _showConfirmation(String name, double amount, {required bool isSend}) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.accent,
              child: Icon(Icons.check_rounded, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 14),
            Text(
              isSend ? 'Payment Sent' : 'Request Sent',
              style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              isSend
                  ? '${formatCurrency(amount)} sent securely to $name.'
                  : 'Requested ${formatCurrency(amount)} from $name.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final activeContact = _selectedContact ?? state.contacts.first;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            'Transfer',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Send Money'), icon: Icon(Icons.send_rounded)),
              ButtonSegment(value: 1, label: Text('Request'), icon: Icon(Icons.call_received_rounded)),
            ],
            selected: {_mode},
            onSelectionChanged: (s) => setState(() => _mode = s.first),
          ),
          const SizedBox(height: 20),
          Text('Select Recipient', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.contacts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final c = state.contacts[idx];
                final isSelected = c.id == activeContact.id;
                return InkWell(
                  onTap: () => setState(() => _selectedContact = c),
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 74,
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? AppColors.primaryLight : Colors.transparent,
                        width: 2,
                      ),
                      color: isSelected ? AppColors.primaryLight.withOpacity(0.08) : Colors.transparent,
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: c.color,
                          child: Text(c.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          c.name.split(' ').first,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Text('Available balance', style: Theme.of(context).textTheme.bodySmall),
                      const Spacer(),
                      Text(
                        formatCurrency(state.walletBalance),
                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.accent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                    decoration: const InputDecoration(
                      labelText: 'Amount (₹)',
                      prefixIcon: Icon(Icons.currency_rupee_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [250, 500, 1000, 2500]
                        .map(
                          (amt) => ActionChip(
                            label: Text('₹$amt'),
                            onPressed: () => _amountController.text = amt.toString(),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      labelText: 'Add a note (optional)',
                      prefixIcon: Icon(Icons.notes_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PaymentSafetyChecklistScreen()),
            ),
            icon: const Icon(Icons.fact_check_outlined, size: 18),
            label: const Text('Run Pre-Payment Safety Checklist'),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => _submit(state),
            icon: Icon(_mode == 0 ? Icons.send_rounded : Icons.request_page_rounded),
            label: Text(
              _mode == 0 ? 'Send to ${activeContact.name.split(' ').first}' : 'Request from ${activeContact.name.split(' ').first}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: _mode == 0 ? AppColors.primary : AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }
}
