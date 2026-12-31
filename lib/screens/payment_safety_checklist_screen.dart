import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _CheckItem {
  final String id;
  final String group;
  final String title;
  final String note;

  const _CheckItem({
    required this.id,
    required this.group,
    required this.title,
    required this.note,
  });
}

class PaymentSafetyChecklistScreen extends StatefulWidget {
  const PaymentSafetyChecklistScreen({super.key});

  @override
  State<PaymentSafetyChecklistScreen> createState() => _PaymentSafetyChecklistScreenState();
}

class _PaymentSafetyChecklistScreenState extends State<PaymentSafetyChecklistScreen> {
  final Set<String> _checked = {};

  static const List<_CheckItem> _items = [
    _CheckItem(
      id: 'p1',
      group: 'Payee & Amount',
      title: 'Confirmed bank-verified payee name',
      note: 'The name displayed by the app matches who I intend to pay.',
    ),
    _CheckItem(
      id: 'p2',
      group: 'Payee & Amount',
      title: 'Verified UPI ID or QR integrity',
      note: 'No suspicious characters or tampered sticker pasted over the QR.',
    ),
    _CheckItem(
      id: 'p3',
      group: 'Payee & Amount',
      title: 'Double-checked exact amount',
      note: 'No extra zeros or decimal mistakes before proceeding.',
    ),
    _CheckItem(
      id: 'd1',
      group: 'Device & Network',
      title: 'Using official app on trusted network',
      note: 'Not connected to open public Wi-Fi or using an unknown APK.',
    ),
    _CheckItem(
      id: 'd2',
      group: 'Device & Network',
      title: 'No screen-sharing app active',
      note: 'AnyDesk, TeamViewer, or similar apps are closed/uninstalled.',
    ),
    _CheckItem(
      id: 's1',
      group: 'PIN & Scam Checks',
      title: 'I am intentionally SENDING money',
      note: 'Not entering my UPI PIN to receive funds, refunds, or cashback.',
    ),
    _CheckItem(
      id: 's2',
      group: 'PIN & Scam Checks',
      title: 'No urgent caller pressuring me',
      note: 'Nobody on a call is rushing me or asking for my OTP/PIN.',
    ),
    _CheckItem(
      id: 's3',
      group: 'PIN & Scam Checks',
      title: 'Keypad shielded from onlookers',
      note: 'My screen is private when entering my secret UPI PIN.',
    ),
  ];

  static const List<String> _groups = ['Payee & Amount', 'Device & Network', 'PIN & Scam Checks'];

  @override
  Widget build(BuildContext context) {
    final total = _items.length;
    final done = _checked.length;
    final ratio = total > 0 ? done / total : 0.0;
    final pct = (ratio * 100).round();

    final statusColor = pct == 100
        ? AppColors.accent
        : pct >= 50
            ? AppColors.warning
            : AppColors.danger;
    final statusLabel = pct == 100
        ? 'Verified Safe to Pay'
        : pct >= 50
            ? 'Almost Ready — Finish Checks'
            : 'High Risk — Verify First';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Safety Checklist'),
        actions: [
          if (_checked.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _checked.clear()),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: statusColor.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      pct == 100 ? Icons.verified_user_rounded : Icons.shield_outlined,
                      color: statusColor,
                      size: 26,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        statusLabel,
                        style: TextStyle(color: statusColor, fontWeight: FontWeight.w800, fontSize: 16),
                      ),
                    ),
                    Text('$pct%', style: TextStyle(color: statusColor, fontWeight: FontWeight.w800, fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    color: statusColor,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$done of $total security checks verified before payment.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ..._groups.map((group) {
            final groupItems = _items.where((e) => e.group == group).toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(group, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: List.generate(groupItems.length, (i) {
                      final item = groupItems[i];
                      final isChecked = _checked.contains(item.id);
                      return Column(
                        children: [
                          if (i > 0) const Divider(height: 1),
                          CheckboxListTile(
                            value: isChecked,
                            activeColor: AppColors.accent,
                            onChanged: (_) => setState(() {
                              if (isChecked) {
                                _checked.remove(item.id);
                              } else {
                                _checked.add(item.id);
                              }
                            }),
                            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                            subtitle: Text(item.note, style: const TextStyle(fontSize: 12)),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            );
          }),
          FilledButton.icon(
            onPressed: pct == 100
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('All checks passed! Proceed safely.')),
                    );
                    Navigator.pop(context, true);
                  }
                : () => setState(() => _checked.addAll(_items.map((e) => e.id))),
            icon: Icon(pct == 100 ? Icons.check_circle_rounded : Icons.done_all_rounded),
            label: Text(pct == 100 ? 'Ready to Pay Safely' : 'Mark All Verified'),
            style: FilledButton.styleFrom(
              backgroundColor: pct == 100 ? AppColors.accent : AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }
}
