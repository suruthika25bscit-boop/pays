import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _FraudTopic {
  final String title;
  final String tag;
  final String howItWorks;
  final List<String> redFlags;
  final List<String> prevention;
  final IconData icon;
  final Color color;

  const _FraudTopic({
    required this.title,
    required this.tag,
    required this.howItWorks,
    required this.redFlags,
    required this.prevention,
    required this.icon,
    required this.color,
  });
}

class FraudAwarenessScreen extends StatefulWidget {
  const FraudAwarenessScreen({super.key});

  @override
  State<FraudAwarenessScreen> createState() => _FraudAwarenessScreenState();
}

class _FraudAwarenessScreenState extends State<FraudAwarenessScreen> {
  String _selected = 'All';
  static const _tabs = ['All', 'Phishing', 'Fake QR', 'Scams', 'Links'];

  static const List<_FraudTopic> _topics = [
    _FraudTopic(
      title: 'Phishing & Fake Alerts',
      tag: 'Phishing',
      icon: Icons.phishing_rounded,
      color: AppColors.danger,
      howItWorks: 'Scammers send urgent SMS, email, or WhatsApp messages pretending to be your bank or UPI app, tricking you into revealing PIN, OTP, or card details.',
      redFlags: [
        'Urgent threats like "Account blocked in 2 hours — update KYC now".',
        'Sender uses personal mobile numbers instead of official bank IDs.',
        'Spelling mistakes, odd grammar, or mismatched bank logos.',
      ],
      prevention: [
        'Never reply to or call numbers listed inside suspicious alerts.',
        'Open your official banking app directly to verify any warning.',
        'Block and report spoofed senders via your carrier or 1930.',
      ],
    ),
    _FraudTopic(
      title: 'Fake QR Codes',
      tag: 'Fake QR',
      icon: Icons.qr_code_2_rounded,
      color: Color(0xFF6D28D9),
      howItWorks: 'Fraudsters send QR codes claiming you will receive money upon scanning, or paste a counterfeit sticker over a genuine shop QR code.',
      redFlags: [
        'A buyer insists you must scan a QR code to receive payment.',
        'Merchant name displayed on screen does not match the shop.',
        'Visible sticker overlay or peeling edges on a printed QR standee.',
      ],
      prevention: [
        'Remember: QR codes are ONLY for sending money, never receiving.',
        'Read the bank-verified payee name aloud before entering your PIN.',
        'Ask the shopkeeper to double-check if the name looks unfamiliar.',
      ],
    ),
    _FraudTopic(
      title: 'Payment & Refund Scams',
      tag: 'Scams',
      icon: Icons.money_off_csred_rounded,
      color: Color(0xFFBE185D),
      howItWorks: 'Scammers exploit online marketplaces, fake customer support, or collect requests labelled "Cashback" / "Refund" to debit your account.',
      redFlags: [
        'Fake "payment received" screenshots without an SMS/app credit.',
        'Collect requests asking for PIN entry to accept a refund.',
        'Callers asking you to install AnyDesk, TeamViewer, or QuickSupport.',
      ],
      prevention: [
        'Always verify credits inside your own bank balance/history.',
        'Decline unexpected collect requests from unknown UPI IDs.',
        'Never share your screen while using banking or UPI apps.',
      ],
    ),
    _FraudTopic(
      title: 'Suspicious & Shortened Links',
      tag: 'Links',
      icon: Icons.link_off_rounded,
      color: Color(0xFFD97706),
      howItWorks: 'Malicious links redirect to look-alike login pages or auto-download APK malware designed to steal SMS OTPs and banking credentials.',
      redFlags: [
        'Shortened URLs (bit.ly, tinyurl) promising prizes or instant loans.',
        'Misspelled look-alike domains (e.g. paytm-refund-help.xyz).',
        'Prompts asking to install an unknown `.apk` file outside Play Store.',
      ],
      prevention: [
        'Avoid tapping payment or KYC links from SMS/social media.',
        'Inspect the exact domain name carefully before visiting.',
        'Install payment apps strictly from official app stores.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final visible = _selected == 'All'
        ? _topics
        : _topics.where((t) => t.tag == _selected).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Fraud Awareness')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF991B1B), AppColors.danger],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.gpp_maybe_rounded, color: Colors.white, size: 28),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Know the Common Tricks', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text(
                        'Recognize phishing, fake QR codes, payment scams, and malicious links before they strike.',
                        style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.35),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final tag = _tabs[idx];
                return ChoiceChip(
                  label: Text(tag),
                  selected: _selected == tag,
                  onSelected: (_) => setState(() => _selected = tag),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          ...visible.map((t) => _TopicCard(topic: t)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.phone_in_talk_rounded, color: AppColors.primary),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Spotted a scam? Report immediately at 1930 or cybercrime.gov.in.',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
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

class _TopicCard extends StatelessWidget {
  final _FraudTopic topic;
  const _TopicCard({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: topic.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(topic.icon, color: topic.color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(topic.title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(topic.howItWorks, style: const TextStyle(fontSize: 13, height: 1.4)),
              const SizedBox(height: 12),
              Text('Red Flags', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: topic.color)),
              const SizedBox(height: 6),
              ...topic.redFlags.map((e) => _MiniBullet(text: e, color: topic.color)),
              const SizedBox(height: 10),
              const Text('How to Stay Safe', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: AppColors.accent)),
              const SizedBox(height: 6),
              ...topic.prevention.map((e) => _MiniBullet(text: e, color: AppColors.accent)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniBullet extends StatelessWidget {
  final String text;
  final Color color;
  const _MiniBullet({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(color: color, fontWeight: FontWeight.w800)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 12.5, height: 1.35))),
        ],
      ),
    );
  }
}
