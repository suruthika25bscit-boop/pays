import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';
import 'awareness_dashboard_screen.dart';
import 'bookmarks_screen.dart';
import 'faq_screen.dart';
import 'safety_quiz_screen.dart';
import 'user_responsibilities_screen.dart';
import 'user_rights_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final totalModules = AwarenessContent.modules.length;
    final doneModules = state.completedModules.length;
    final learningProgress = totalModules > 0 ? doneModules / totalModules : 0.0;
    const totalQuiz = 8;
    final quizPct = ((state.bestQuizScore / totalQuiz) * 100).round();

    final name = state.currentUser?.name ?? MockData.userName;
    final upiId = state.currentUser?.upiId ?? MockData.userHandle;
    final email = state.currentUser?.email ?? MockData.userEmail;
    final phone = state.currentUser?.phone ?? '9876543210';

    return SafeArea(
      child: ResponsiveContent(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            ResponsiveBreakpoints.horizontalPadding(context),
            16,
            ResponsiveBreakpoints.horizontalPadding(context),
            28,
          ),
          children: [
          Text(
            'Profile',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          state.currentUser?.initials ?? 'SR',
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 2),
                            Text(upiId, style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Verified',
                          style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  _DetailRow(icon: Icons.mail_outline_rounded, label: 'Email', value: email),
                  const SizedBox(height: 8),
                  _DetailRow(icon: Icons.phone_android_rounded, label: 'Mobile', value: '+91 $phone'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Safety Progress', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.emoji_events_rounded,
                  color: AppColors.warning,
                  label: 'Best Quiz Score',
                  value: '${state.bestQuizScore}/$totalQuiz',
                  sub: '$quizPct% accuracy',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SafetyQuizScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.bookmarks_rounded,
                  color: AppColors.primaryLight,
                  label: 'Saved Articles',
                  value: '${state.bookmarkedModuleIds.length}',
                  sub: 'Bookmarked',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BookmarksScreen()),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AwarenessDashboardScreen()),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.school_rounded, color: AppColors.accent, size: 20),
                        const SizedBox(width: 8),
                        const Text('Learning Progress', style: TextStyle(fontWeight: FontWeight.w700)),
                        const Spacer(),
                        Text(
                          '$doneModules/$totalModules modules',
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.accent),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: learningProgress,
                        minHeight: 8,
                        color: AppColors.accent,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      doneModules == totalModules
                          ? 'Completed all UPI safety learning modules!'
                          : 'Tap to continue learning in the Awareness Hub.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text('Preferences', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Appearance', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode_outlined, size: 17)),
                            ButtonSegment(value: ThemeMode.system, label: Text('Auto'), icon: Icon(Icons.brightness_auto_outlined, size: 17)),
                            ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode_outlined, size: 17)),
                          ],
                          selected: {state.themeMode},
                          onSelectionChanged: (s) => state.setThemeMode(s.first),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.fingerprint_rounded),
                  title: const Text('Biometric Login', style: TextStyle(fontWeight: FontWeight.w600)),
                  value: state.biometricEnabled,
                  onChanged: state.toggleBiometric,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.security_rounded),
                  title: const Text('Two-Factor Auth', style: TextStyle(fontWeight: FontWeight.w600)),
                  value: state.twoFactorEnabled,
                  onChanged: state.toggleTwoFactor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Account & Resources', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.account_balance_outlined),
                  title: const Text('Linked Bank Accounts', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('HDFC Bank •••• 3120'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('HDFC Bank •••• 3120 is your primary account.')),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.gavel_rounded),
                  title: const Text('User Rights & Regulations', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Consumer protection & complaints'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const UserRightsScreen()),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.handshake_rounded),
                  title: const Text('User Responsibilities', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Safe UPI usage & precautions'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const UserResponsibilitiesScreen()),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bookmarks_outlined),
                  title: const Text('Saved Articles', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${state.bookmarkedModuleIds.length} bookmarked'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BookmarksScreen()),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded),
                  title: const Text('Help & Security FAQs', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Common UPI security doubts'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const FaqScreen()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: state.signOut,
            icon: const Icon(Icons.logout_rounded, color: AppColors.danger),
            label: const Text('Sign Out', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w600)),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.danger.withOpacity(0.4)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: AppColors.primaryLight),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const Spacer(),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final String sub;
  final VoidCallback onTap;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.sub,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              Text(sub, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}
