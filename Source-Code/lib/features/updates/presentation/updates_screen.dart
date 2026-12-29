import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/notifications_controller.dart';

class UpdatesScreen extends ConsumerStatefulWidget {
  const UpdatesScreen({super.key});

  @override
  ConsumerState<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends ConsumerState<UpdatesScreen> {
  static const _categories = ['All', 'Announcements', 'Reminders', 'Updates'];
  String _selectedCategory = 'All';

  void _showPreferencesSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(notificationsControllerProvider);
          final textTheme = Theme.of(context).textTheme;

          return Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Notification Preferences', style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Choose which election alerts appear in your feed.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.md),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Election Announcements'),
                  subtitle: const Text('Awareness drives & civic notices'),
                  value: state.announcementsEnabled,
                  onChanged: (v) => ref
                      .read(notificationsControllerProvider.notifier)
                      .updatePreferences(announcementsEnabled: v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Registration Reminders'),
                  subtitle: const Text('Form 6 deadlines & photo ID alerts'),
                  value: state.remindersEnabled,
                  onChanged: (v) => ref
                      .read(notificationsControllerProvider.notifier)
                      .updatePreferences(remindersEnabled: v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Important Updates'),
                  subtitle: const Text('Voter roll verification & schedules'),
                  value: state.updatesEnabled,
                  onChanged: (v) => ref
                      .read(notificationsControllerProvider.notifier)
                      .updatePreferences(updatesEnabled: v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Quiet Hours (10 PM – 7 AM)'),
                  subtitle: const Text('Mute non-urgent alerts overnight'),
                  value: state.quietHoursEnabled,
                  onChanged: (v) => ref
                      .read(notificationsControllerProvider.notifier)
                      .updatePreferences(quietHoursEnabled: v),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationsControllerProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final visible = state.visibleNotifications;
    final filtered = _selectedCategory == 'All'
        ? visible
        : visible
            .where((n) => n.categoryLabel == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.notifications_active_rounded,
                color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            const Text('Notifications'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notification Preferences',
            icon: const Icon(Icons.tune_rounded),
            onPressed: _showPreferencesSheet,
          ),
          IconButton(
            tooltip: 'Election Information',
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => context.push('/election-info'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Summary hero banner
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.unreadCount == 0
                                ? 'All Caught Up!'
                                : '${state.unreadCount} Unread Notification${state.unreadCount == 1 ? '' : 's'}',
                            style: textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Stay informed with announcements, registration reminders, and roll updates.',
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (state.unreadCount > 0) ...[
                      const SizedBox(width: AppSpacing.sm),
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.white.withValues(alpha: 0.18),
                        ),
                        onPressed: () => ref
                            .read(notificationsControllerProvider.notifier)
                            .markAllAsRead(),
                        child: const Text('Mark Read'),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Category filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final category in _categories) ...[
                      ChoiceChip(
                        label: Text(category),
                        selected: _selectedCategory == category,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title: '$_selectedCategory Feed',
                trailing: TextButton.icon(
                  onPressed: _showPreferencesSheet,
                  icon: const Icon(Icons.tune_rounded, size: 16),
                  label: const Text('Preferences'),
                ),
              ),
              if (filtered.isEmpty)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppEmptyState(
                    icon: Icons.notifications_off_outlined,
                    title: 'No notifications shown',
                    subtitle:
                        'Enable this category in Notification Preferences to see updates.',
                    actionLabel: 'Open Preferences',
                    onAction: _showPreferencesSheet,
                  ),
                )
              else
                for (final item in filtered) ...[
                  _NotificationCard(
                    item: item,
                    isRead: state.isRead(item.id),
                    onTap: () => ref
                        .read(notificationsControllerProvider.notifier)
                        .markAsRead(item.id),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.isRead,
    required this.onTap,
  });

  final ElectionNotification item;
  final bool isRead;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
            child: Icon(item.icon, color: colorScheme.primary, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item.categoryLabel,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(item.dateLabel, style: textTheme.bodySmall),
                    if (!isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(item.summary, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
