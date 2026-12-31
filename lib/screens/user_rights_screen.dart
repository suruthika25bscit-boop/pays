import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'user_responsibilities_screen.dart';

class UserRightsScreen extends StatelessWidget {
  const UserRightsScreen({super.key});

  static const List<Map<String, dynamic>> _rights = [
    {
      'title': 'Limited / Zero Liability',
      'desc': 'If an unauthorized transaction occurs due to bank or system failure — or is reported within 3 working days — RBI rules protect you with zero liability.',
      'icon': Icons.shield_rounded,
      'color': AppColors.accent,
    },
    {
      'title': 'Right to Transparency',
      'desc': 'Payment apps must clearly display payee name, exact amount, fees (if any), and UTR reference ID before and after every transaction.',
      'icon': Icons.visibility_rounded,
      'color': AppColors.primaryLight,
    },
    {
      'title': 'Right to Data Privacy',
      'desc': 'Your bank details and UPI PIN cannot be shared with merchants or third parties without explicit consent.',
      'icon': Icons.privacy_tip_rounded,
      'color': Color(0xFF6D28D9),
    },
    {
      'title': 'Right to Auto-Reversal',
      'desc': 'For failed UPI debits where money is not credited to the receiver, banks must auto-reverse funds within T+1 working days (compensation applies for delay).',
      'icon': Icons.replay_circle_filled_rounded,
      'color': Color(0xFF0D9488),
    },
  ];

  static const List<Map<String, String>> _escalation = [
    {
      'step': '1',
      'title': 'UPI App / Bank Support',
      'desc': 'Raise a dispute in your app using the UTR/reference ID. Expect initial acknowledgment within 24–48 hours.',
    },
    {
      'step': '2',
      'title': 'National Cybercrime Portal (1930)',
      'desc': 'For fraud/scams, call 1930 immediately or file a report at cybercrime.gov.in to freeze destination accounts.',
    },
    {
      'step': '3',
      'title': 'Bank Nodal Officer',
      'desc': 'Escalate to your bank’s Grievance Redressal / Nodal Officer if unresolved within 7 days.',
    },
    {
      'step': '4',
      'title': 'RBI Integrated Ombudsman',
      'desc': 'If no resolution after 30 days (or unsatisfactory reply), file free at cms.rbi.org.in or call 14448.',
    },
  ];

  static const List<Map<String, String>> _regulations = [
    {
      'title': 'RBI Limited Liability Circular',
      'desc': 'Defines customer protection windows (3 days = zero liability; 4–7 days = capped liability) for unauthorized electronic banking transactions.',
    },
    {
      'title': 'NPCI UPI Dispute Framework',
      'desc': 'Mandates standardized UDIR complaint tracking and T+1 auto-reversal timelines across all member banks and PSP apps.',
    },
    {
      'title': 'Mandatory Two-Factor Auth',
      'desc': 'Device binding (SIM + hardware) plus secret UPI PIN ensures every debit requires explicit user authorization.',
    },
    {
      'title': 'Payment Safety Limits',
      'desc': 'Standard UPI cap (₹1,00,000/day, higher for select categories) and 24-hour cooling limits help curb large fraud losses.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Rights & Regulations')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [AppColors.primary, Color(0xFF1E3A8A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.gavel_rounded, color: Colors.white, size: 26),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Know Your Rights', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text(
                        'Consumer protection laws, dispute escalation steps, and RBI/NPCI guidelines that safeguard you.',
                        style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.35),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Consumer Protection Rights', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._rights.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: (r['color'] as Color).withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(r['icon'] as IconData, color: r['color'] as Color, size: 22),
                  ),
                  title: Text(r['title'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(r['desc'] as String, style: const TextStyle(fontSize: 12.5, height: 1.35)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('How to File & Escalate a Complaint', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._escalation.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.primary,
                        child: Text(e['step']!, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                            const SizedBox(height: 3),
                            Text(e['desc']!, style: const TextStyle(fontSize: 12.5, height: 1.35)),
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
          Text('Key Digital Payment Regulations', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._regulations.map(
            (reg) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.verified_outlined, color: AppColors.accent, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(reg['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(reg['desc']!, style: const TextStyle(fontSize: 12.5, height: 1.35)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const UserResponsibilitiesScreen()),
            ),
            icon: const Icon(Icons.handshake_rounded),
            label: const Text('View User Responsibilities'),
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
