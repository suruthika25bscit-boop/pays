import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'bookmarks_screen.dart';
import 'secure_upi_tutorial_screen.dart';
import 'upi_intro_screen.dart';
import 'user_rights_screen.dart';

class LearningModule {
  final String id;
  final String title;
  final String category;
  final String duration;
  final IconData icon;
  final Color color;
  final String summary;
  final List<String> lessons;

  const LearningModule({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.icon,
    required this.color,
    required this.summary,
    required this.lessons,
  });
}

class AwarenessContent {
  static const List<String> safetyTips = [
    'You NEVER need to enter your UPI PIN to receive money or claim cashback.',
    'Always verify the recipient name on screen before confirming a transfer.',
    'Never install remote-access apps like AnyDesk or TeamViewer for "refunds".',
    'Scan QR codes only when paying — never scan a QR to get paid.',
    'Set a lower daily UPI transaction limit on your primary bank account.',
    'Ignore urgent SMS/WhatsApp links warning about KYC expiry or account blocks.',
  ];

  static const List<LearningModule> modules = [
    LearningModule(
      id: 'mod_upi_basics',
      title: 'How UPI Actually Works',
      category: 'Basics',
      duration: '3 min',
      icon: Icons.account_balance_wallet_rounded,
      color: AppColors.primaryLight,
      summary: 'Understand MPIN, VPA, and why pushing money differs from receiving.',
      lessons: [
        'A UPI PIN authorizes money leaving your account — never entering it.',
        'Your Virtual Payment Address (VPA) hides your bank account number.',
        'Always cross-check the bank-verified payee name before pressing Pay.',
      ],
    ),
    LearningModule(
      id: 'mod_qr_scams',
      title: 'Spotting Fake QR Codes',
      category: 'Scam Defense',
      duration: '4 min',
      icon: Icons.qr_code_2_rounded,
      color: AppColors.danger,
      summary: 'Learn how fraudsters swap shop stickers and send fake "receive" QRs.',
      lessons: [
        'Inspect merchant QR stickers for peeling edges or pasted overlays.',
        'Reject any marketplace buyer who sends a QR code to "pay" you.',
        'Confirm payment receipt in your own bank app, not a screenshot.',
      ],
    ),
    LearningModule(
      id: 'mod_collect_req',
      title: 'Collect Request Traps',
      category: 'Scam Defense',
      duration: '3 min',
      icon: Icons.request_page_rounded,
      color: Color(0xFF6D28D9),
      summary: 'Recognize disguised debit requests claiming to be refunds or prizes.',
      lessons: [
        'Fraudsters label collect requests as "Cashback Credited" or "Refund".',
        'Check whether the button reads "Pay" — if so, money leaves your account.',
        'Decline and block unknown senders immediately.',
      ],
    ),
    LearningModule(
      id: 'mod_phishing',
      title: 'Phishing & Fake Support',
      category: 'Fraud Prevention',
      duration: '5 min',
      icon: Icons.phishing_rounded,
      color: Color(0xFFD97706),
      summary: 'Avoid fake customer care numbers, spoofed links, and OTP calls.',
      lessons: [
        'Only use helpline numbers listed inside your official bank or UPI app.',
        'Banks never call asking for OTP, card CVV, or UPI PIN.',
        'Watch for look-alike URLs with extra hyphens or strange domains.',
      ],
    ),
    LearningModule(
      id: 'mod_golden_hour',
      title: 'Golden Hour Response',
      category: 'Emergency',
      duration: '4 min',
      icon: Icons.sos_rounded,
      color: Color(0xFFBE185D),
      summary: 'Step-by-step actions to take immediately after a suspected fraud.',
      lessons: [
        'Call the National Cybercrime Helpline 1930 within minutes.',
        'File a complaint at cybercrime.gov.in with the UTR/reference ID.',
        'Save screenshots, phone numbers, and chat logs as evidence.',
      ],
    ),
  ];

  static const List<String> dos = [
    'Use app lock and biometrics on every payment app.',
    'Check the exact amount and receiver name before entering PIN.',
    'Enable SMS/email alerts for all bank transactions.',
    'Report suspicious numbers or IDs immediately.',
  ];

  static const List<String> donts = [
    'Never share your UPI PIN, OTP, or screen with anyone.',
    'Never click unknown cashback, lottery, or KYC links.',
    'Never trust payment screenshots without checking your balance.',
    'Never call customer care numbers found in random web ads.',
  ];
}

class AwarenessDashboardScreen extends StatefulWidget {
  const AwarenessDashboardScreen({super.key});

  @override
  State<AwarenessDashboardScreen> createState() => _AwarenessDashboardScreenState();
}

class _AwarenessDashboardScreenState extends State<AwarenessDashboardScreen> {
  String _selectedCategory = 'All';
  static const _categories = ['All', 'Basics', 'Scam Defense', 'Fraud Prevention', 'Emergency'];

  void _openModule(BuildContext context, AppState state, LearningModule module) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        final isDone = state.completedModules.contains(module.id);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: module.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(module.icon, color: module.color, size: 26),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(module.title, style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        Text('${module.category} • ${module.duration}', style: Theme.of(ctx).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(module.summary, style: const TextStyle(fontSize: 13.5, height: 1.4)),
              const SizedBox(height: 14),
              ...module.lessons.map(
                (lesson) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle_rounded, color: module.color, size: 19),
                      const SizedBox(width: 10),
                      Expanded(child: Text(lesson, style: const TextStyle(fontSize: 13.5, height: 1.35))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () {
                  state.toggleModuleComplete(module.id);
                  Navigator.pop(ctx);
                },
                icon: Icon(isDone ? Icons.replay_rounded : Icons.done_all_rounded),
                label: Text(isDone ? 'Mark as Incomplete' : 'Mark Module Complete'),
                style: FilledButton.styleFrom(
                  backgroundColor: isDone ? AppColors.primaryLight : AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final total = AwarenessContent.modules.length;
    final doneCount = state.completedModules.length;
    final progress = total > 0 ? doneCount / total : 0.0;

    final filtered = _selectedCategory == 'All'
        ? AwarenessContent.modules
        : AwarenessContent.modules.where((m) => m.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('UPI Awareness Hub'),
        actions: [
          IconButton(
            tooltip: 'Saved Bookmarks',
            icon: Badge(
              isLabelVisible: state.bookmarkedModuleIds.isNotEmpty,
              label: Text('${state.bookmarkedModuleIds.length}'),
              child: const Icon(Icons.bookmarks_outlined),
            ),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BookmarksScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.school_rounded, color: Colors.white, size: 22),
                    const SizedBox(width: 8),
                    const Text(
                      'Learning Progress',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    const Spacer(),
                    Text(
                      '$doneCount/$total done',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  doneCount == total
                      ? 'All modules complete! You are UPI Fraud Aware.'
                      : 'Complete short modules to stay ahead of payment scams.',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.menu_book_rounded, color: AppColors.primaryLight),
              ),
              title: const Text('New to UPI? Start Here', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              subtitle: const Text('Meaning, how it works & basic concepts', style: TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const UpiIntroScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.gavel_rounded, color: AppColors.accent),
              ),
              title: const Text('Your Rights & RBI Rules', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              subtitle: const Text('Consumer protection & complaint escalation', style: TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const UserRightsScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF0284C7).withOpacity(0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.route_rounded, color: Color(0xFF0284C7)),
              ),
              title: const Text('Step-by-Step Safe Payment', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              subtitle: const Text('Interactive 6-step secure UPI tutorial', style: TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SecureUpiTutorialScreen()),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Quick Safety Tips',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 108,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AwarenessContent.safetyTips.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, idx) => Container(
                width: 245,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.primaryLight.withOpacity(0.18)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.lightbulb_outline_rounded, color: AppColors.warning, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'Tip #${idx + 1}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.warning,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Text(
                        AwarenessContent.safetyTips[idx],
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, height: 1.35, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Learning Modules',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final cat = _categories[idx];
                return ChoiceChip(
                  label: Text(cat),
                  selected: _selectedCategory == cat,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          ...filtered.map((m) {
            final isDone = state.completedModules.contains(m.id);
            final isSaved = state.bookmarkedModuleIds.contains(m.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _openModule(context, state, m),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: m.color.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(m.icon, color: m.color, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(m.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              const SizedBox(height: 2),
                              Text(
                                '${m.category} • ${m.duration}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: isSaved ? 'Remove bookmark' : 'Bookmark article',
                          icon: Icon(
                            isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                            color: isSaved ? AppColors.primaryLight : Colors.grey,
                          ),
                          onPressed: () {
                            state.toggleBookmark(m.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(isSaved ? 'Removed from bookmarks.' : 'Saved to bookmarks.'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                        Icon(
                          isDone ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
                          color: isDone ? AppColors.accent : Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),
          Text(
            'Fraud Prevention: Do’s & Don’ts',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _GuideCard(
            title: 'Always Do',
            color: AppColors.accent,
            icon: Icons.verified_rounded,
            items: AwarenessContent.dos,
          ),
          const SizedBox(height: 12),
          _GuideCard(
            title: 'Never Do',
            color: AppColors.danger,
            icon: Icons.block_rounded,
            items: AwarenessContent.donts,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFBE185D).withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFBE185D).withOpacity(0.35)),
            ),
            child: const Row(
              children: [
                Icon(Icons.support_agent_rounded, color: Color(0xFFBE185D), size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Lost money to a UPI scam?', style: TextStyle(fontWeight: FontWeight.w800)),
                      SizedBox(height: 2),
                      Text(
                        'Call 1930 immediately or report at cybercrime.gov.in with your UTR number.',
                        style: TextStyle(fontSize: 12, height: 1.3),
                      ),
                    ],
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

class _GuideCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final List<String> items;

  const _GuideCard({
    required this.title,
    required this.color,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: color, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: color, fontWeight: FontWeight.w800)),
                    Expanded(child: Text(item, style: const TextStyle(fontSize: 13, height: 1.35))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
