import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UpiSafetyGuideScreen extends StatefulWidget {
  const UpiSafetyGuideScreen({super.key});

  @override
  State<UpiSafetyGuideScreen> createState() => _UpiSafetyGuideScreenState();
}

class _UpiSafetyGuideScreenState extends State<UpiSafetyGuideScreen> {
  final Set<int> _checked = {};

  static const List<Map<String, String>> _pinRules = [
    {'title': 'Never Enter PIN to Receive Money', 'desc': 'PIN is strictly for sending funds or checking your bank balance.'},
    {'title': 'Avoid Predictable Digits', 'desc': 'Do not use birth years, 1234, 0000, or parts of your phone number.'},
    {'title': 'Shield Your Screen in Public', 'desc': 'Cover the keypad when entering your PIN at crowded shops or ATMs.'},
    {'title': 'Use Different PINs Per App', 'desc': 'Never reuse your ATM PIN or phone passcode as your UPI PIN.'},
  ];

  static const List<Map<String, String>> _otpRules = [
    {'title': 'Never Read OTPs on Calls', 'desc': 'Banks, UPI apps, and police never call asking for your OTP.'},
    {'title': 'Ignore Auto-Forward SMS Codes', 'desc': 'Do not dial unfamiliar *21* or *401* call/SMS forwarding codes.'},
    {'title': 'Watch for SIM Swap Signs', 'desc': 'If mobile signal drops suddenly for hours, contact your carrier immediately.'},
    {'title': 'Keep Screen-Share Apps Off', 'desc': 'Uninstall AnyDesk, TeamViewer, or QuickSupport if asked by strangers.'},
  ];

  static const List<String> _checklist = [
    'Verified the exact payee name displayed by the bank',
    'Confirmed I am sending (not unexpectedly paying a collect request)',
    'Double-checked the payment amount and decimal digits',
    'Using an official UPI app on a locked personal device',
    'Confirmed no unknown screen-share app or call is active',
  ];

  @override
  Widget build(BuildContext context) {
    final readyCount = _checked.length;
    final totalCheck = _checklist.length;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('UPI Safety Guide'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.pin_rounded), text: 'PIN'),
              Tab(icon: Icon(Icons.sms_outlined), text: 'OTP'),
              Tab(icon: Icon(Icons.verified_user_outlined), text: 'Practices'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _RuleListTab(
              bannerTitle: 'PIN Protection',
              bannerText: 'Your UPI PIN is the digital key to your bank account. Treat it like cash in your pocket.',
              bannerColor: AppColors.primary,
              bannerIcon: Icons.lock_rounded,
              rules: _pinRules,
              alertText: 'Changed phones or suspect shoulder surfing? Reset your UPI PIN inside your official app immediately.',
            ),
            _RuleListTab(
              bannerTitle: 'OTP Security',
              bannerText: 'One-Time Passwords verify your identity for device linking and high-risk actions — keep them secret.',
              bannerColor: const Color(0xFFD97706),
              bannerIcon: Icons.security_rounded,
              rules: _otpRules,
              alertText: 'Red Flag: If anyone claims you must share an OTP to "cancel a wrong order" or "stop a deduction", hang up immediately.',
            ),
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.accent.withOpacity(0.35)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.fact_check_rounded, color: AppColors.accent),
                          const SizedBox(width: 8),
                          const Text('Pre-Payment Safety Check', style: TextStyle(fontWeight: FontWeight.w800)),
                          const Spacer(),
                          Text('$readyCount/$totalCheck', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.accent)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: readyCount / totalCheck,
                          minHeight: 7,
                          color: AppColors.accent,
                          backgroundColor: Colors.grey.withOpacity(0.2),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Column(
                    children: List.generate(_checklist.length, (i) {
                      final checked = _checked.contains(i);
                      return CheckboxListTile(
                        value: checked,
                        onChanged: (_) => setState(() {
                          if (checked) {
                            _checked.remove(i);
                          } else {
                            _checked.add(i);
                          }
                        }),
                        activeColor: AppColors.accent,
                        title: Text(_checklist[i], style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500)),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Everyday Safe Habits', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 10),
                        const _Bullet(text: 'Avoid public Wi-Fi when making bank or UPI payments.'),
                        const _Bullet(text: 'Keep Android OS and payment apps updated regularly.'),
                        const _Bullet(text: 'Review SMS alerts and statements once a week.'),
                        const _Bullet(text: 'Save 1930 (Cybercrime Helpline) in your phone contacts.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RuleListTab extends StatelessWidget {
  final String bannerTitle;
  final String bannerText;
  final Color bannerColor;
  final IconData bannerIcon;
  final List<Map<String, String>> rules;
  final String alertText;

  const _RuleListTab({
    required this.bannerTitle,
    required this.bannerText,
    required this.bannerColor,
    required this.bannerIcon,
    required this.rules,
    required this.alertText,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: bannerColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white24,
                child: Icon(bannerIcon, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(bannerTitle, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(bannerText, style: const TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.35)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...rules.map(
          (r) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                leading: Icon(Icons.shield_outlined, color: bannerColor),
                title: Text(r['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(r['desc']!, style: const TextStyle(fontSize: 12.5, height: 1.35)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.danger.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.danger.withOpacity(0.35)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: AppColors.danger, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(alertText, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.35))),
            ],
          ),
        ),
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.w800)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13, height: 1.35))),
        ],
      ),
    );
  }
}
