import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../../auth/data/auth_controller.dart';
import '../../updates/data/notifications_controller.dart';
import '../data/notes_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _addReminder(WidgetRef ref) {
    ref.read(notesRepositoryProvider).addNote(
          title: 'Polling Reminder #${DateTime.now().second}',
          content: 'Bring valid photo ID and verify booth location.',
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final s = ref.watch(appStringsProvider);
    final language = ref.watch(languageControllerProvider);
    final authUser = ref.watch(authControllerProvider).user;
    final unreadCount = ref.watch(notificationsControllerProvider).unreadCount;
    final notesAsync = ref.watch(notesStreamProvider);
    final isWide = ResponsiveLayout.isWide(context);
    final firstName = (authUser?.fullName ?? '').trim().split(' ').first;
    final greeting = firstName.isNotEmpty
        ? '${s.helloPrefix} $firstName'
        : s.welcomeDefault;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: Row(
          children: [
            Icon(Icons.how_to_vote_rounded, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                s.appName,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: Size.zero,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () =>
                ref.read(languageControllerProvider.notifier).toggleLanguage(),
            child: Text(
              language == AppLanguage.english ? 'தமிழ்' : 'EN',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: colorScheme.primary,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: s.searchTooltip,
            icon: const Icon(Icons.search_rounded),
            onPressed: () => context.push('/search'),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: s.importantUpdates,
            icon: unreadCount > 0
                ? Badge(
                    label: Text('$unreadCount'),
                    child: const Icon(Icons.notifications_outlined),
                  )
                : const Icon(Icons.notifications_outlined),
            onPressed: () => context.go('/updates'),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: s.profileTooltip,
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero greeting banner
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            authUser?.isEmailVerified == true
                                ? Icons.verified_rounded
                                : Icons.how_to_vote_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              authUser?.isEmailVerified == true
                                  ? s.verifiedVoter
                                  : s.tagline,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      greeting,
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      s.heroSubtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Quick-access cards
              SectionHeader(title: s.quickAccess),
              GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 4 : 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 136,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _QuickAccessCard(
                    icon: Icons.app_registration_rounded,
                    title: s.qaRegister,
                    subtitle: s.qaRegisterSub,
                    onTap: () => context.push('/registration-guide'),
                  ),
                  _QuickAccessCard(
                    icon: Icons.verified_user_rounded,
                    title: s.qaEligibility,
                    subtitle: s.qaEligibilitySub,
                    onTap: () => context.push('/eligibility'),
                  ),
                  _QuickAccessCard(
                    icon: Icons.location_on_rounded,
                    title: s.qaBooth,
                    subtitle: s.qaBoothSub,
                    onTap: () => context.push('/polling-station'),
                  ),
                  _QuickAccessCard(
                    icon: Icons.campaign_rounded,
                    title: s.qaUpdates,
                    subtitle: s.qaUpdatesSub,
                    onTap: () => context.go('/updates'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Voter Services highlight
              SectionHeader(
                title: s.voterServices,
                trailing: TextButton(
                  onPressed: () => context.go('/services'),
                  child: Text(s.exploreAll),
                ),
              ),
              AppCard(
                onTap: () => context.push('/documents'),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusSm),
                      ),
                      child: Icon(Icons.description_rounded,
                          color: colorScheme.primary),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.docChecklistTitle,
                              style: textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(
                            s.docChecklistSub,
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Important Updates preview
              SectionHeader(
                title: s.importantUpdates,
                trailing: TextButton(
                  onPressed: () => context.go('/updates'),
                  child: Text(s.viewAll),
                ),
              ),
              for (final update in kElectionNotifications.take(2)) ...[
                AppCard(
                  onTap: () => context.go('/updates'),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(update.icon,
                            color: colorScheme.primary, size: 20),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(update.title, style: textTheme.titleMedium),
                            const SizedBox(height: 2),
                            Text(update.summary, style: textTheme.bodySmall),
                            const SizedBox(height: 4),
                            Text(
                              '${update.categoryLabel} · ${update.dateLabel}',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              // Offline-first personal polling reminders (Drift SQLite)
              SectionHeader(
                title: s.myReminders,
                trailing: TextButton.icon(
                  onPressed: () => _addReminder(ref),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(s.add),
                ),
              ),
              notesAsync.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (err, _) => AppCard(
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: AppColors.error),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(child: Text('Database error: $err')),
                    ],
                  ),
                ),
                data: (notes) {
                  if (notes.isEmpty) {
                    return AppCard(
                      padding: EdgeInsets.zero,
                      child: AppEmptyState(
                        icon: Icons.event_note_rounded,
                        title: s.noReminders,
                        subtitle: s.noRemindersSub,
                        actionLabel: s.addReminder,
                        onAction: () => _addReminder(ref),
                      ),
                    );
                  }
                  return Column(
                    children: [
                      for (final note in notes) ...[
                        AppCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              backgroundColor:
                                  colorScheme.primary.withValues(alpha: 0.1),
                              child: Icon(
                                Icons.bookmark_outline_rounded,
                                color: colorScheme.primary,
                              ),
                            ),
                            title: Text(note.title, style: textTheme.titleMedium),
                            subtitle: note.content.isNotEmpty
                                ? Text(note.content, style: textTheme.bodyMedium)
                                : null,
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline_rounded),
                              onPressed: () => ref
                                  .read(notesRepositoryProvider)
                                  .deleteNote(note.id),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addReminder(ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Reminder'),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: colorScheme.primary),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            style: textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            subtitle,
            style: textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
