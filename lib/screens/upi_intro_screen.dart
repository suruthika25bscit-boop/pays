import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'awareness_dashboard_screen.dart';

class UpiIntroScreen extends StatelessWidget {
  const UpiIntroScreen({super.key});

  static const List<Map<String, String>> _steps = [
    {
      'step': '1',
      'title': 'Link Bank Account',
      'desc': 'Connect your bank account using your registered mobile number and debit card details.',
    },
    {
      'step': '2',
      'title': 'Create UPI ID & PIN',
      'desc': 'Set a unique Virtual Payment Address (like name@bank) and a secret 4 or 6-digit UPI PIN.',
    },
    {
      'step': '3',
      'title': 'Initiate Payment',
      'desc': 'Scan a QR code, enter a UPI ID, or pick a contact and verify the receiver’s bank name.',
    },
    {
      'step': '4',
      'title': 'Authenticate & Settle',
      'desc': 'Enter your UPI PIN to authorize. NPCI transfers money directly bank-to-bank in seconds.',
    },
  ];

  static const List<Map<String, dynamic>> _concepts = [
    {
      'title': 'UPI ID (VPA)',
      'desc': 'A virtual address like user@okaxis that replaces sharing account numbers or IFSC codes.',
      'icon': Icons.alternate_email_rounded,
      'color': AppColors.primaryLight,
    },
    {
      'title': 'UPI PIN (MPIN)',
      'desc': 'Your secret passcode required ONLY to send money or check balance — never to receive.',
      'icon': Icons.pin_rounded,
      'color': AppColors.danger,
    },
    {
      'title': 'NPCI',
      'desc': 'National Payments Corporation of India — the organization that operates the UPI network.',
      'icon': Icons.account_balance_rounded,
      'color': AppColors.accent,
    },
    {
      'title': 'QR Code',
      'desc': 'Encodes the payee’s UPI ID so you can pay quickly without typing details manually.',
      'icon': Icons.qr_code_2_rounded,
      'color': Color(0xFF6D28D9),
    },
    {
      'title': 'Collect Request',
      'desc': 'A pull request asking you to approve a payment. Always inspect carefully before approving.',
      'icon': Icons.request_quote_rounded,
      'color': Color(0xFFD97706),
    },
    {
      'title': 'UTR / Ref Number',
      'desc': 'A unique 12-digit transaction ID used to track payments or file fraud complaints.',
      'icon': Icons.receipt_long_rounded,
      'color': Color(0xFF0284C7),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Introduction to UPI')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: Color(0xFF4ADE80), size: 24),
                    SizedBox(width: 6),
                    Text(
                      'WHAT IS UPI?',
                      style: TextStyle(
                        color: Color(0xFF4ADE80),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Unified Payments Interface',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 8),
                Text(
                  'UPI is a real-time payment system developed by NPCI that links multiple bank accounts into a single mobile app for instant 24×7 money transfers.',
                  style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'How UPI Works',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          ..._steps.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          s['step']!,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                            const SizedBox(height: 3),
                            Text(
                              s['desc']!,
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.35,
                                color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Basic Concepts',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          ..._concepts.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: (c['color'] as Color).withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(c['icon'] as IconData, color: c['color'] as Color, size: 22),
                  ),
                  title: Text(c['title'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(c['desc'] as String, style: const TextStyle(fontSize: 12.5, height: 1.3)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.accent.withOpacity(0.35)),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_rounded, color: AppColors.accent),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Remember: Receiving money via UPI is automatic. Never enter your UPI PIN to get paid.',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const AwarenessDashboardScreen()),
            ),
            icon: const Icon(Icons.school_rounded),
            label: const Text('Explore Awareness Hub'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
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
