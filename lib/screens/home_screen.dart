import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/transaction_tile.dart';
import 'awareness_dashboard_screen.dart';
import 'fraud_awareness_screen.dart';
import 'fraud_reporting_screen.dart';
import 'safety_quiz_screen.dart';
import 'transactions_screen.dart';
import 'upi_safety_guide_screen.dart';
import 'upi_safety_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openFeature(BuildContext context, String id) {
    if (id == 'safe_tips') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AwarenessDashboardScreen()),
      );
      return;
    }
    if (id == 'collect_guard') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const UpiSafetyGuideScreen()),
      );
      return;
    }
    if (id == 'scam_alerts') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const FraudAwarenessScreen()),
      );
      return;
    }
    if (id == 'report_fraud') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const FraudReportingScreen()),
      );
      return;
    }
    if (id == 'safety_quiz') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const SafetyQuizScreen()),
      );
      return;
    }
    final feature = UpiSafetyData.features.firstWhere((f) => f.id == id);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => UpiSafetyFeatureScreen(feature: feature)),
    );
  }

  void _showNotifications(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text('Notifications', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    state.markAllNotificationsRead();
                    Navigator.pop(ctx);
                  },
                  child: const Text('Mark all read'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...state.notifications.take(5).map(
                  (n) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: n.isRead
                          ? Colors.grey.withOpacity(0.15)
                          : AppColors.accent.withOpacity(0.15),
                      child: Icon(
                        Icons.notifications_outlined,
                        color: n.isRead ? Colors.grey : AppColors.accent,
                        size: 20,
                      ),
                    ),
                    title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    subtitle: Text(n.body, style: const TextStyle(fontSize: 12)),
                    trailing: Text(formatShortDate(n.time), style: const TextStyle(fontSize: 11)),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final recent = state.transactions.take(3).toList();
    final safetyScore = (state.biometricEnabled ? 46 : 26) + (state.twoFactorEnabled ? 46 : 24);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.shield_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PaySafe Shield', style: Theme.of(context).textTheme.bodySmall),
                    Text(
                      'Hi, ${(state.currentUser?.name ?? MockData.userName).split(' ').first}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              Stack(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => _showNotifications(context, state),
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                  if (state.unreadNotifications > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.28),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF4ADE80).withOpacity(0.5)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_rounded, color: Color(0xFF4ADE80), size: 14),
                          const SizedBox(width: 5),
                          Text(
                            'Safety Score $safetyScore/100',
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: state.toggleBalanceVisibility,
                      icon: Icon(
                        state.hideBalance ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        color: Colors.white70,
                        size: 20,
                      ),
                      tooltip: state.hideBalance ? 'Show balance' : 'Hide balance',
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('Wallet Balance', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text(
                  state.hideBalance ? '••••••••' : formatCurrency(state.walletBalance),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: safetyScore / 100,
                    minHeight: 7,
                    backgroundColor: Colors.white24,
                    color: safetyScore >= 80 ? const Color(0xFF4ADE80) : AppColors.warning,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  safetyScore >= 80
                      ? 'Great! Biometrics & 2FA keep your UPI payments protected.'
                      : 'Enable Biometrics & 2FA in Profile to boost your safety score.',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              QuickActionButton(
                icon: Icons.qr_code_scanner_rounded,
                label: 'QR Check',
                color: AppColors.primaryLight,
                onTap: () => _openFeature(context, 'qr_check'),
              ),
              QuickActionButton(
                icon: Icons.verified_user_rounded,
                label: 'Verify ID',
                color: AppColors.accent,
                onTap: () => _openFeature(context, 'verify_upi'),
              ),
              QuickActionButton(
                icon: Icons.warning_amber_rounded,
                label: 'Alerts',
                color: AppColors.danger,
                onTap: () => _openFeature(context, 'scam_alerts'),
              ),
              QuickActionButton(
                icon: Icons.sos_rounded,
                label: '1930 SOS',
                color: const Color(0xFFBE185D),
                onTap: () => _openFeature(context, 'report_fraud'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.warning.withOpacity(0.35)),
            ),
            child: Row(
              children: [
                const Icon(Icons.tips_and_updates_rounded, color: AppColors.warning),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Golden Rule: Never enter your UPI PIN to receive money or claim cashback.',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.3),
                  ),
                ),
                TextButton(
                  onPressed: () => _openFeature(context, 'collect_guard'),
                  child: const Text('Learn'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'UPI Safety Center',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AwarenessDashboardScreen()),
                ),
                child: const Text('Open Hub'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: UpiSafetyData.features.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.28,
            ),
            itemBuilder: (context, index) {
              final f = UpiSafetyData.features[index];
              return _SafetyFeatureCard(
                feature: f,
                onTap: () => _openFeature(context, f.id),
              );
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => state.setTab(1),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ...recent.map(
            (tx) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TransactionTile(
                item: tx,
                onTap: () => showTransactionReceipt(context, tx),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyFeatureCard extends StatelessWidget {
  final UpiSafetyFeature feature;
  final VoidCallback onTap;

  const _SafetyFeatureCard({required this.feature, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: feature.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(feature.icon, color: feature.color, size: 20),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: feature.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      feature.badge,
                      style: TextStyle(
                        color: feature.color,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                feature.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
              ),
              const SizedBox(height: 2),
              Text(
                feature.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
