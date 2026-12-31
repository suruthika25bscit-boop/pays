import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UserResponsibilitiesScreen extends StatefulWidget {
  const UserResponsibilitiesScreen({super.key});

  @override
  State<UserResponsibilitiesScreen> createState() => _UserResponsibilitiesScreenState();
}

class _UserResponsibilitiesScreenState extends State<UserResponsibilitiesScreen> {
  final Set<int> _pledged = {};

  static const List<Map<String, dynamic>> _responsibilities = [
    {
      'title': 'Protect Your Credentials',
      'desc': 'Keep your UPI PIN, OTP, card CVV, and banking passwords confidential. Never write them down or share them over calls, SMS, or email.',
      'icon': Icons.key_rounded,
      'color': AppColors.primaryLight,
    },
    {
      'title': 'Secure Your Device & SIM',
      'desc': 'Use screen lock, biometrics, and strong app locks. Report a lost phone or SIM card to your telecom provider and bank immediately.',
      'icon': Icons.phone_locked_rounded,
      'color': AppColors.accent,
    },
    {
      'title': 'Verify Before Every Payment',
      'desc': 'Double-check the bank-verified recipient name, UPI ID, and exact amount before authorizing. Never rush under pressure.',
      'icon': Icons.fact_check_rounded,
      'color': Color(0xFF6D28D9),
    },
    {
      'title': 'Use Trusted Apps & Networks',
      'desc': 'Install UPI apps only from official stores, keep them updated, and avoid conducting payments over unsecured public Wi-Fi.',
      'icon': Icons.verified_user_rounded,
      'color': Color(0xFF0D9488),
    },
    {
      'title': 'Monitor & Report Quickly',
      'desc': 'Keep SMS/email transaction alerts active, review your history weekly, and report suspicious activity within hours at 1930.',
      'icon': Icons.notification_important_rounded,
      'color': AppColors.danger,
    },
  ];

  static const List<String> _precautions = [
    'I will never enter my UPI PIN to receive money or claim cashback.',
    'I will never install screen-sharing apps on a stranger’s request.',
    'I will ignore urgent KYC, lottery, or refund links from unknown senders.',
    'I will verify merchant names before paying via QR codes.',
    'I will keep daily UPI limits reasonable and review statements regularly.',
  ];

  @override
  Widget build(BuildContext context) {
    final count = _pledged.length;
    final total = _precautions.length;

    return Scaffold(
      appBar: AppBar(title: const Text('User Responsibilities')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF065F46), AppColors.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.handshake_rounded, color: Colors.white, size: 26),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Safe UPI Starts With You', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text(
                        'Security is a shared effort. Follow these responsibilities and precautions for worry-free payments.',
                        style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.35),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Core Responsibilities', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._responsibilities.map(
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
          Row(
            children: [
              Text('My Safe UPI Pledge', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const Spacer(),
              Text('$count/$total checked', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.accent, fontSize: 12.5)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: count / total,
              minHeight: 7,
              color: AppColors.accent,
              backgroundColor: Colors.grey.withOpacity(0.2),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: List.generate(_precautions.length, (i) {
                final checked = _pledged.contains(i);
                return CheckboxListTile(
                  value: checked,
                  activeColor: AppColors.accent,
                  onChanged: (_) => setState(() {
                    if (checked) {
                      _pledged.remove(i);
                    } else {
                      _pledged.add(i);
                    }
                  }),
                  title: Text(_precautions[i], style: const TextStyle(fontSize: 13, height: 1.35)),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline_rounded, color: AppColors.primary),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Note: Sharing your PIN or OTP voluntarily may impact liability protection during a dispute.',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
