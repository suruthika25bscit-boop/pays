import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UpiSafetyFeature {
  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final IconData icon;
  final Color color;
  final List<String> keyPoints;

  const UpiSafetyFeature({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.icon,
    required this.color,
    required this.keyPoints,
  });
}

class UpiSafetyData {
  static const List<UpiSafetyFeature> features = [
    UpiSafetyFeature(
      id: 'scam_alerts',
      title: 'Scam Alerts',
      subtitle: 'Live UPI fraud warnings',
      badge: 'Live',
      icon: Icons.warning_amber_rounded,
      color: AppColors.danger,
      keyPoints: [
        'Watch out for fake customer care numbers on search engines.',
        'Ignore urgent SMS links claiming KYC or account suspension.',
        'Never share OTP, screen-share apps, or UPI PIN with callers.',
      ],
    ),
    UpiSafetyFeature(
      id: 'qr_check',
      title: 'QR Safety Check',
      subtitle: 'Spot tampered QR codes',
      badge: 'Tool',
      icon: Icons.qr_code_scanner_rounded,
      color: AppColors.primaryLight,
      keyPoints: [
        'Scanning a QR is ONLY for paying money — never for receiving.',
        'Verify the merchant name on screen before entering your PIN.',
        'Check for sticker overlays pasted over genuine shop QR codes.',
      ],
    ),
    UpiSafetyFeature(
      id: 'verify_upi',
      title: 'Verify UPI ID',
      subtitle: 'Check VPA before paying',
      badge: 'Tool',
      icon: Icons.verified_user_rounded,
      color: AppColors.accent,
      keyPoints: [
        'Confirm the exact registered payee name before approving.',
        'Be cautious of look-alike handles with extra dots or numbers.',
        'Prefer verified business handles for online purchases.',
      ],
    ),
    UpiSafetyFeature(
      id: 'collect_guard',
      title: 'PIN & Collect Guard',
      subtitle: 'Avoid fake collect requests',
      badge: 'Guide',
      icon: Icons.phonelink_lock_rounded,
      color: Color(0xFF6D28D9),
      keyPoints: [
        'You NEVER need to enter your UPI PIN to receive money.',
        'Decline unexpected collect requests from unknown senders.',
        'Double-check "Pay" vs "Receive" prompts on every screen.',
      ],
    ),
    UpiSafetyFeature(
      id: 'phishing_check',
      title: 'Link Checker',
      subtitle: 'Detect phishing URLs',
      badge: 'Tool',
      icon: Icons.link_off_rounded,
      color: Color(0xFFD97706),
      keyPoints: [
        'Do not click shortened links promising cashback or refunds.',
        'Check the domain carefully for misspellings of bank names.',
        'Always open your official UPI app directly instead of links.',
      ],
    ),
    UpiSafetyFeature(
      id: 'safety_quiz',
      title: 'Safety Quiz',
      subtitle: 'Test your scam awareness',
      badge: 'Learn',
      icon: Icons.quiz_rounded,
      color: Color(0xFF0284C7),
      keyPoints: [
        'Practice spotting common social engineering tricks.',
        'Learn how to react within the golden hour of a fraud.',
        'Boost your PaySafe Safety Score as you complete modules.',
      ],
    ),
    UpiSafetyFeature(
      id: 'safe_tips',
      title: 'Safety Tips',
      subtitle: 'Best habits for safe UPI',
      badge: 'Guide',
      icon: Icons.lightbulb_outline_rounded,
      color: Color(0xFF0D9488),
      keyPoints: [
        'Keep app lock and biometric verification turned on.',
        'Set lower daily transaction limits for secondary accounts.',
        'Review your transaction history regularly for unknown debits.',
      ],
    ),
    UpiSafetyFeature(
      id: 'report_fraud',
      title: 'Report Fraud',
      subtitle: 'Helpline 1930 & checklist',
      badge: 'SOS',
      icon: Icons.support_agent_rounded,
      color: Color(0xFFBE185D),
      keyPoints: [
        'Call the National Cybercrime Helpline immediately: 1930.',
        'Report online at cybercrime.gov.in with the UTR/reference ID.',
        'Notify your bank immediately to freeze or flag the transaction.',
      ],
    ),
  ];
}

class UpiSafetyFeatureScreen extends StatelessWidget {
  final UpiSafetyFeature feature;

  const UpiSafetyFeatureScreen({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(feature.title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: feature.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: feature.color.withOpacity(0.25)),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: feature.color,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(feature.icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: feature.color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          feature.badge.toUpperCase(),
                          style: TextStyle(
                            color: feature.color,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        feature.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        feature.subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Essential Safety Checklist',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...feature.keyPoints.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle_rounded, color: feature.color, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(point, style: const TextStyle(fontSize: 14, height: 1.4)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.shield_rounded),
            label: const Text('Back to Home'),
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
