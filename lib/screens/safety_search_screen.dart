import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'awareness_dashboard_screen.dart';
import 'faq_screen.dart';
import 'fraud_awareness_screen.dart';
import 'fraud_reporting_screen.dart';
import 'link_checker_screen.dart';
import 'payment_safety_checklist_screen.dart';
import 'qr_safety_checker_screen.dart';
import 'safety_quiz_screen.dart';
import 'secure_upi_tutorial_screen.dart';
import 'upi_intro_screen.dart';
import 'upi_safety_guide_screen.dart';
import 'user_responsibilities_screen.dart';
import 'user_rights_screen.dart';
import 'verify_upi_screen.dart';

class _SearchEntry {
  final String title;
  final String subtitle;
  final String category;
  final String keywords;
  final IconData icon;
  final Color color;
  final Widget Function() destination;

  const _SearchEntry({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.keywords,
    required this.icon,
    required this.color,
    required this.destination,
  });
}

class SafetySearchScreen extends StatefulWidget {
  const SafetySearchScreen({super.key});

  @override
  State<SafetySearchScreen> createState() => _SafetySearchScreenState();
}

class _SafetySearchScreenState extends State<SafetySearchScreen> {
  final _controller = TextEditingController();
  String _query = '';
  String _category = 'All';

  static const _categories = ['All', 'Topics', 'Fraud', 'Guidelines', 'FAQ'];
  static const _suggestions = ['PIN', 'QR Code', 'Phishing', '1930', 'RBI', 'Refund', 'OTP'];

  static final List<_SearchEntry> _entries = [
    _SearchEntry(
      title: 'Introduction to UPI',
      subtitle: 'Meaning, working process, VPA, NPCI & basics',
      category: 'Topics',
      keywords: 'upi meaning npci vpa basics intro how it works utr',
      icon: Icons.menu_book_rounded,
      color: AppColors.primaryLight,
      destination: () => const UpiIntroScreen(),
    ),
    _SearchEntry(
      title: 'UPI Awareness Hub',
      subtitle: 'Learning modules, daily tips & fraud prevention',
      category: 'Topics',
      keywords: 'dashboard modules learning tips awareness hub bookmarks',
      icon: Icons.school_rounded,
      color: AppColors.accent,
      destination: () => const AwarenessDashboardScreen(),
    ),
    _SearchEntry(
      title: 'Step-by-Step Safe Payment Tutorial',
      subtitle: 'Interactive 6-step guide for secure UPI transfers',
      category: 'Guidelines',
      keywords: 'tutorial step by step pay safe transaction guide',
      icon: Icons.route_rounded,
      color: const Color(0xFF0284C7),
      destination: () => const SecureUpiTutorialScreen(),
    ),
    _SearchEntry(
      title: 'PIN Protection & OTP Security',
      subtitle: 'Rules to safeguard your UPI PIN and OTP codes',
      category: 'Guidelines',
      keywords: 'pin mpin otp sim swap screen share anydesk password',
      icon: Icons.phonelink_lock_rounded,
      color: const Color(0xFF6D28D9),
      destination: () => const UpiSafetyGuideScreen(),
    ),
    _SearchEntry(
      title: 'Phishing & Fake Alerts',
      subtitle: 'Spot fake KYC SMS, spoofed callers & urgent threats',
      category: 'Fraud',
      keywords: 'phishing sms kyc alert fake bank spoof fraud',
      icon: Icons.phishing_rounded,
      color: AppColors.danger,
      destination: () => const FraudAwarenessScreen(),
    ),
    _SearchEntry(
      title: 'QR Safety Checker Tool',
      subtitle: 'Parse & inspect a UPI QR payload before paying',
      category: 'Fraud',
      keywords: 'qr code fake sticker scan analyzer tool payload',
      icon: Icons.qr_code_scanner_rounded,
      color: const Color(0xFF6D28D9),
      destination: () => const QrSafetyCheckerScreen(),
    ),
    _SearchEntry(
      title: 'Verify UPI ID Tool',
      subtitle: 'Validate any VPA handle & detect spoof keywords',
      category: 'Fraud',
      keywords: 'verify vpa upi id handle check spoof tool',
      icon: Icons.verified_user_rounded,
      color: AppColors.accent,
      destination: () => const VerifyUpiScreen(),
    ),
    _SearchEntry(
      title: 'Phishing Link Checker Tool',
      subtitle: 'Inspect suspicious URLs without opening them',
      category: 'Fraud',
      keywords: 'url link checker phishing shortener bitly apk scam',
      icon: Icons.link_off_rounded,
      color: const Color(0xFFD97706),
      destination: () => const LinkCheckerScreen(),
    ),
    _SearchEntry(
      title: 'Report Fraud & Emergency 1930',
      subtitle: 'Official cybercrime portal, RBI ombudsman & SOS steps',
      category: 'Fraud',
      keywords: 'report 1930 cybercrime complaint rbi ombudsman 14448 chakshu emergency',
      icon: Icons.support_agent_rounded,
      color: const Color(0xFFBE185D),
      destination: () => const FraudReportingScreen(),
    ),
    _SearchEntry(
      title: 'Pre-Payment Safety Checklist',
      subtitle: 'Verify payee, amount, network & PIN before paying',
      category: 'Guidelines',
      keywords: 'checklist verify before paying security check',
      icon: Icons.fact_check_rounded,
      color: AppColors.accent,
      destination: () => const PaymentSafetyChecklistScreen(),
    ),
    _SearchEntry(
      title: 'User Rights & RBI Regulations',
      subtitle: 'Zero liability, auto-reversal & complaint escalation',
      category: 'Guidelines',
      keywords: 'rights rbi regulations consumer protection liability reversal t+1',
      icon: Icons.gavel_rounded,
      color: AppColors.primary,
      destination: () => const UserRightsScreen(),
    ),
    _SearchEntry(
      title: 'User Responsibilities & Pledge',
      subtitle: 'Safe UPI habits & precautions every user should follow',
      category: 'Guidelines',
      keywords: 'responsibilities precautions pledge safe usage habits',
      icon: Icons.handshake_rounded,
      color: const Color(0xFF0D9488),
      destination: () => const UserResponsibilitiesScreen(),
    ),
    _SearchEntry(
      title: 'UPI Safety Quiz',
      subtitle: 'Test your scam-spotting skills with 8 questions',
      category: 'Topics',
      keywords: 'quiz test score questions game learn',
      icon: Icons.quiz_rounded,
      color: const Color(0xFF0284C7),
      destination: () => const SafetyQuizScreen(),
    ),
    _SearchEntry(
      title: 'Security FAQs',
      subtitle: 'Answers to common UPI security & failed payment doubts',
      category: 'FAQ',
      keywords: 'faq doubts questions help wrong transfer limit failed payment wifi',
      icon: Icons.help_outline_rounded,
      color: AppColors.primaryLight,
      destination: () => const FaqScreen(),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String value) {
    _controller.text = value;
    _controller.selection = TextSelection.fromPosition(TextPosition(offset: value.length));
    setState(() => _query = value.trim());
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final results = _entries.where((e) {
      final matchesCat = _category == 'All' || e.category == _category;
      final matchesText = q.isEmpty ||
          e.title.toLowerCase().contains(q) ||
          e.subtitle.toLowerCase().contains(q) ||
          e.keywords.contains(q);
      return matchesCat && matchesText;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search PaySafe')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (v) => setState(() => _query = v.trim()),
              decoration: InputDecoration(
                hintText: 'Search UPI topics, scams, RBI rules...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => _applyQuery(''),
                      )
                    : null,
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
          if (_query.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
              child: Text('Popular searches', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: _suggestions
                    .map((s) => ActionChip(label: Text(s), onPressed: () => _applyQuery(s)))
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text('No matching safety topics found.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, idx) {
                      final r = results[idx];
                      return Card(
                        child: ListTile(
                          leading: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: r.color.withOpacity(0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(r.icon, color: r.color, size: 22),
                          ),
                          title: Text(r.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                          subtitle: Text(r.subtitle, style: const TextStyle(fontSize: 12)),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => r.destination()),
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
