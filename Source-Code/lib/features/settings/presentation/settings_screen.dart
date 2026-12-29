import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../../auth/data/auth_controller.dart';
import '../../onboarding/data/onboarding_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to sign out of Electra?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(authControllerProvider.notifier).logout();
    if (!context.mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final language = ref.watch(languageControllerProvider);
    final s = ref.watch(appStringsProvider);
    final authUser = ref.watch(authControllerProvider).user;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.settings_rounded, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            Text(s.settingsTitle),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 720,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeader(title: s.accountSection),
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.12),
                        child: Icon(Icons.person_rounded,
                            color: colorScheme.primary),
                      ),
                      title: Text(
                        authUser?.fullName ?? 'Guest Voter',
                        style: textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        authUser?.email ?? 'Not signed in',
                        style: textTheme.bodyMedium,
                      ),
                      trailing: authUser?.isEmailVerified == true
                          ? const Icon(Icons.verified_rounded,
                              color: AppColors.success)
                          : const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/profile'),
                    ),
                    const Divider(height: AppSpacing.lg),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: AppColors.error.withValues(alpha: 0.1),
                        child: const Icon(Icons.logout_rounded,
                            color: AppColors.error),
                      ),
                      title: Text(
                        s.logout,
                        style: textTheme.titleMedium
                            ?.copyWith(color: AppColors.error),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _confirmLogout(context, ref),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(title: s.languageSection),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.translate_rounded,
                            color: colorScheme.primary),
                        const SizedBox(width: AppSpacing.sm),
                        Text(s.languageSection, style: textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(s.languageSubtitle, style: textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<AppLanguage>(
                        segments: const [
                          ButtonSegment(
                            value: AppLanguage.english,
                            label: Text('English'),
                            icon: Icon(Icons.language_rounded),
                          ),
                          ButtonSegment(
                            value: AppLanguage.tamil,
                            label: Text('தமிழ்'),
                            icon: Icon(Icons.translate_rounded),
                          ),
                        ],
                        selected: {language},
                        onSelectionChanged: (selection) {
                          ref
                              .read(languageControllerProvider.notifier)
                              .setLanguage(selection.first);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(title: s.appearanceSection),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.themeMode, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(s.themeModeSub, style: textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        segments: [
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text(s.themeSystem),
                            icon: const Icon(Icons.brightness_auto_outlined),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text(s.themeLight),
                            icon: const Icon(Icons.light_mode_outlined),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text(s.themeDark),
                            icon: const Icon(Icons.dark_mode_outlined),
                          ),
                        ],
                        selected: {themeMode},
                        onSelectionChanged: (selection) {
                          ref
                              .read(themeModeProvider.notifier)
                              .setThemeMode(selection.first);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(title: s.aboutSection),
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.info_outline_rounded,
                            color: colorScheme.primary),
                      ),
                      title: Text('Design System', style: textTheme.titleMedium),
                      subtitle: Text(
                        'Blue & White Material 3 · English & தமிழ் · Responsive',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    const Divider(height: AppSpacing.lg),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.admin_panel_settings_rounded,
                            color: colorScheme.primary),
                      ),
                      title: Text('Admin Dashboard',
                          style: textTheme.titleMedium),
                      subtitle: Text(
                        'Manage FAQs, articles, announcements & voter info',
                        style: textTheme.bodySmall,
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/admin/login'),
                    ),
                    const Divider(height: AppSpacing.lg),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.help_outline_rounded,
                            color: colorScheme.primary),
                      ),
                      title: Text('FAQs & Help', style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/faq'),
                    ),
                    const Divider(height: AppSpacing.lg),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.replay_rounded,
                            color: colorScheme.primary),
                      ),
                      title: Text(s.replayOnboarding,
                          style: textTheme.titleMedium),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () async {
                        await ref
                            .read(onboardingCompletedProvider.notifier)
                            .resetOnboarding();
                        if (!context.mounted) return;
                        context.go('/onboarding');
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
