import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'awareness_dashboard_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  void _openArticle(BuildContext context, AppState state, LearningModule module) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: module.color.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(module.icon, color: module.color, size: 24),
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
            const SizedBox(height: 12),
            ...module.lessons.map(
              (lesson) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_rounded, color: module.color, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(lesson, style: const TextStyle(fontSize: 13, height: 1.35))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {
                state.toggleBookmark(module.id);
                Navigator.pop(ctx);
              },
              icon: const Icon(Icons.bookmark_remove_outlined, color: AppColors.danger),
              label: const Text('Remove Bookmark', style: TextStyle(color: AppColors.danger)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final saved = AwarenessContent.modules
        .where((m) => state.bookmarkedModuleIds.contains(m.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Articles')),
      body: saved.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bookmark_border_rounded, size: 64, color: Colors.grey.withOpacity(0.5)),
                    const SizedBox(height: 12),
                    Text(
                      'No bookmarks yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Save important UPI safety articles from the Awareness Hub for quick offline reading.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, height: 1.4),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const AwarenessDashboardScreen()),
                      ),
                      icon: const Icon(Icons.explore_rounded),
                      label: const Text('Browse Articles'),
                      style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              itemCount: saved.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final m = saved[idx];
                return Card(
                  child: ListTile(
                    onTap: () => _openArticle(context, state, m),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: m.color.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(m.icon, color: m.color, size: 22),
                    ),
                    title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    subtitle: Text('${m.category} • ${m.duration}', style: Theme.of(context).textTheme.bodySmall),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_rounded, color: AppColors.primaryLight),
                      tooltip: 'Remove bookmark',
                      onPressed: () => state.toggleBookmark(m.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
