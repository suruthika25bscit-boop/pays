import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _FaqItem {
  final String category;
  final String question;
  final String answer;

  const _FaqItem(this.category, this.question, this.answer);
}

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  String _query = '';
  String _category = 'All';
  static const _categories = ['All', 'PIN & OTP', 'Scams', 'Failed Payments', 'Limits'];

  static const List<_FaqItem> _faqs = [
    _FaqItem('PIN & OTP', 'Do I need to enter my UPI PIN to receive money?', 'No. Receiving money is automatic. You ONLY enter your UPI PIN when sending money or checking your bank balance.'),
    _FaqItem('PIN & OTP', 'Should I ever share an OTP with bank customer care?', 'Never. Genuine bank or UPI app staff never call or text asking for your OTP, UPI PIN, or card CVV.'),
    _FaqItem('PIN & OTP', 'What if someone saw me enter my UPI PIN?', 'Open your official UPI app immediately and reset your UPI PIN to a new, hard-to-guess code.'),
    _FaqItem('Scams', 'Can scanning a QR code credit money to my account?', 'No. Scanning a QR code only initiates a debit (payment). Reject anyone who sends a QR code to "pay" you.'),
    _FaqItem('Scams', 'What should I do with an unknown collect request?', 'Tap Decline immediately and block the sender. Never approve requests labelled "Refund" or "Cashback".'),
    _FaqItem('Scams', 'How do I report a UPI fraud quickly?', 'Call the 24×7 National Cybercrime Helpline 1930 right away and file a report at cybercrime.gov.in with your UTR number.'),
    _FaqItem('Failed Payments', 'Money was debited, but the payment failed. Will I get it back?', 'Yes. Under NPCI rules, failed UPI debits are auto-reversed within T+1 working days. Raise a dispute in-app if delayed.'),
    _FaqItem('Failed Payments', 'I accidentally transferred money to the wrong UPI ID. What now?', 'Contact your bank and UPI app support immediately with the UTR ID to raise a recall request.'),
    _FaqItem('Limits', 'What is the daily UPI transaction limit?', 'Standard UPI allows up to ₹1,00,000 per day for most categories (banks may set lower limits for new users).'),
    _FaqItem('Limits', 'Is UPI safe to use on public Wi-Fi?', 'Avoid making payments on open public Wi-Fi. Prefer your personal mobile data network for stronger security.'),
  ];

  @override
  Widget build(BuildContext context) {
    final visible = _faqs.where((f) {
      final matchesCat = _category == 'All' || f.category == _category;
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          f.question.toLowerCase().contains(q) ||
          f.answer.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Security FAQs')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.trim()),
              decoration: const InputDecoration(
                hintText: 'Search UPI security doubts...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final cat = _categories[idx];
                return ChoiceChip(
                  label: Text(cat),
                  selected: _category == cat,
                  onSelected: (_) => setState(() => _category = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('No matching FAQs found.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                    itemCount: visible.length,
                    itemBuilder: (context, idx) {
                      final f = visible[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            shape: const Border(),
                            leading: const Icon(Icons.help_outline_rounded, color: AppColors.primaryLight),
                            title: Text(
                              f.question,
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                            ),
                            subtitle: Text(
                              f.category,
                              style: TextStyle(
                                fontSize: 11,
                                color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                              ),
                            ),
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(f.answer, style: const TextStyle(fontSize: 13, height: 1.4)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
