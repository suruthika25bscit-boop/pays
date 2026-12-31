import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class SafetyRemindersScreen extends StatelessWidget {
  const SafetyRemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final items = state.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts & Safety Reminders'),
        actions: [
          if (state.unreadNotifications > 0)
            TextButton(
              onPressed: state.markAllNotificationsRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.tips_and_updates_rounded, color: Color(0xFFFDE047), size: 22),
                    SizedBox(width: 8),
                    Text(
                      'Fraud Prevention Reminder',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  state.currentSafetyTip,
                  style: const TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () {
                    final tip = state.sendSafetyReminderNotification();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Reminder added: $tip')),
                    );
                  },
                  icon: const Icon(Icons.notifications_active_rounded, size: 18),
                  label: const Text('Send Safety Reminder Now'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Reminder Settings', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.wb_sunny_outlined, color: AppColors.warning),
                  title: const Text('Daily Fraud Prevention Tip', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Receive one quick UPI safety tip every morning'),
                  value: state.dailyTipsEnabled,
                  onChanged: state.setDailyTipsEnabled,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primaryLight),
                  title: const Text('QR Payment Caution', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Remind to verify payee name before scanning'),
                  value: state.qrReminderEnabled,
                  onChanged: state.setQrReminderEnabled,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.shield_outlined, color: AppColors.accent),
                  title: const Text('Weekly Security Checkup', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Prompt to review history & active UPI limits'),
                  value: state.weeklyCheckupEnabled,
                  onChanged: state.setWeeklyCheckupEnabled,
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text('Recent Notifications', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const Spacer(),
              Text('${state.unreadNotifications} unread', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 10),
          if (items.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No notifications yet.')),
              ),
            )
          else
            ...items.map(
              (n) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    onTap: () => state.markNotificationRead(n.id),
                    leading: CircleAvatar(
                      backgroundColor: n.isRead
                          ? Colors.grey.withOpacity(0.14)
                          : AppColors.accent.withOpacity(0.16),
                      child: Icon(
                        n.isRead ? Icons.notifications_none_rounded : Icons.notifications_active_rounded,
                        color: n.isRead ? Colors.grey : AppColors.accent,
                        size: 20,
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            n.title,
                            style: TextStyle(
                              fontWeight: n.isRead ? FontWeight.w600 : FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (!n.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                          ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(n.body, style: const TextStyle(fontSize: 12.5, height: 1.3)),
                    ),
                    trailing: Text(formatShortDate(n.time), style: const TextStyle(fontSize: 11)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
