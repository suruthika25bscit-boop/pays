import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';

class _Channel {
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
  final Color color;

  const _Channel({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class FraudReportingScreen extends StatefulWidget {
  const FraudReportingScreen({super.key});

  @override
  State<FraudReportingScreen> createState() => _FraudReportingScreenState();
}

class _FraudReportingScreenState extends State<FraudReportingScreen> {
  final Set<int> _gathered = {};

  static const List<_Channel> _channels = [
    _Channel(
      title: 'Cybercrime Helpline',
      subtitle: '24×7 emergency fraud freeze support',
      value: AppConstants.cybercrimeHelpline,
      icon: Icons.call_rounded,
      color: AppColors.danger,
    ),
    _Channel(
      title: 'National Cybercrime Portal',
      subtitle: 'File an official online complaint',
      value: AppConstants.cybercrimePortal,
      icon: Icons.language_rounded,
      color: AppColors.primaryLight,
    ),
    _Channel(
      title: 'RBI Integrated Ombudsman',
      subtitle: 'Escalate unresolved bank disputes (free)',
      value: AppConstants.rbiOmbudsmanPortal,
      icon: Icons.account_balance_rounded,
      color: AppColors.accent,
    ),
    _Channel(
      title: 'RBI Contact Center',
      subtitle: 'Toll-free grievance helpline',
      value: AppConstants.rbiHelpline,
      icon: Icons.support_agent_rounded,
      color: Color(0xFF0D9488),
    ),
    _Channel(
      title: 'Chakshu Fraud Reporting',
      subtitle: 'Report scam SMS, calls, & WhatsApp',
      value: AppConstants.chakshuPortal,
      icon: Icons.report_gmailerrorred_rounded,
      color: Color(0xFFD97706),
    ),
  ];

  static const List<Map<String, String>> _steps = [
    {'step': '1', 'title': 'Act Within Minutes', 'desc': 'The faster you report, the higher the chance banks can freeze the stolen funds.'},
    {'step': '2', 'title': 'Call 1930 Immediately', 'desc': 'Share the debited amount, bank name, date/time, and 12-digit UTR number.'},
    {'step': '3', 'title': 'Notify Your Bank & App', 'desc': 'Raise a fraud dispute inside your UPI app and temporarily block affected cards/UPI.'},
    {'step': '4', 'title': 'File Written Complaint', 'desc': 'Submit full details & evidence on cybercrime.gov.in and save the acknowledgement ID.'},
  ];

  static const List<String> _evidence = [
    '12-digit UTR / Transaction reference number',
    'Screenshots of payment debit & SMS alerts',
    'Scammer’s UPI ID, phone number, or bank account',
    'Chat logs, emails, fake links, or call recordings',
  ];

  void _copy(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $label: $value')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Fraud & SOS')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF9D174D), Color(0xFFBE185D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.emergency_rounded, color: Colors.white, size: 26),
                    SizedBox(width: 8),
                    Text('GOLDEN HOUR EMERGENCY', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Lost money to a UPI scam?', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                const Text(
                  'Call 1930 immediately. Early reporting helps freeze funds before withdrawal.',
                  style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.35),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () => _copy(context, 'Helpline', '1930'),
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: const Text('Copy Helpline: 1930', style: TextStyle(fontWeight: FontWeight.w700)),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF9D174D),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Official Complaint Channels', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._channels.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: c.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(c.icon, color: c.color, size: 22),
                  ),
                  title: Text(c.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  subtitle: Text('${c.subtitle}\n${c.value}', style: const TextStyle(fontSize: 12, height: 1.35)),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    tooltip: 'Copy',
                    onPressed: () => _copy(context, c.title, c.value),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('Emergency Action Steps', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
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
                        radius: 15,
                        backgroundColor: AppColors.danger,
                        child: Text(s['step']!, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                            const SizedBox(height: 3),
                            Text(s['desc']!, style: const TextStyle(fontSize: 12.5, height: 1.35)),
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
          Text('Evidence Checklist', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: List.generate(_evidence.length, (i) {
                final done = _gathered.contains(i);
                return CheckboxListTile(
                  value: done,
                  activeColor: AppColors.accent,
                  onChanged: (_) => setState(() {
                    if (done) {
                      _gathered.remove(i);
                    } else {
                      _gathered.add(i);
                    }
                  }),
                  title: Text(_evidence[i], style: const TextStyle(fontSize: 13)),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
