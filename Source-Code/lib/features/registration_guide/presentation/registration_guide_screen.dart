import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/registration_guide_controller.dart';

class _OfficialLink {
  const _OfficialLink({
    required this.title,
    required this.value,
    required this.description,
    required this.icon,
  });

  final String title;
  final String value;
  final String description;
  final IconData icon;
}

const List<_OfficialLink> _officialLinks = [
  _OfficialLink(
    title: 'Voter Services Portal',
    value: 'https://voters.eci.gov.in',
    description: 'Submit Form 6, update details, and download e-EPIC.',
    icon: Icons.public_rounded,
  ),
  _OfficialLink(
    title: 'Election Commission of India',
    value: 'https://www.eci.gov.in',
    description: 'Official announcements, schedules, and guidelines.',
    icon: Icons.account_balance_rounded,
  ),
  _OfficialLink(
    title: 'Electoral Roll Search',
    value: 'https://electoralsearch.eci.gov.in',
    description: 'Search your name in the voter list and view booth details.',
    icon: Icons.search_rounded,
  ),
  _OfficialLink(
    title: 'Voter Helpline Number',
    value: '1950',
    description: 'Toll-free official assistance for registration queries.',
    icon: Icons.call_rounded,
  ),
];

const List<String> _requiredDetails = [
  'Full legal name matching government ID proof',
  'Date of birth proof (birth certificate, passport, PAN, or school record)',
  'Proof of current residential address (utility bill, Aadhaar, lease, or bank statement)',
  'Recent color passport-size photograph',
  'Active mobile number and email address for status updates',
];

class RegistrationGuideScreen extends ConsumerWidget {
  const RegistrationGuideScreen({super.key});

  Future<void> _copy(BuildContext context, String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied: $value')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registrationGuideProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Registration Guide'),
        actions: [
          if (state.completedCount > 0)
            TextButton(
              onPressed: () =>
                  ref.read(registrationGuideProvider.notifier).reset(),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress hero card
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
                        color: state.isComplete
                            ? AppColors.success
                            : Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        state.isComplete
                            ? 'All Steps Completed!'
                            : 'Step-by-Step Guide',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      '${state.completedCount} of ${state.totalCount} Steps Completed',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Follow these instructions to register smoothly online or at your local electoral office.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: state.progress,
                        minHeight: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.25),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Step-by-step instructions
              SectionHeader(
                title: 'Step-by-Step Instructions',
                trailing: TextButton(
                  onPressed: () => context.push('/eligibility'),
                  child: const Text('Check Eligibility'),
                ),
              ),
              for (final step in kRegistrationSteps) ...[
                AppCard(
                  onTap: () => ref
                      .read(registrationGuideProvider.notifier)
                      .toggleStep(step.id),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: CheckboxListTile(
                    value: state.completedIds.contains(step.id),
                    onChanged: (_) => ref
                        .read(registrationGuideProvider.notifier)
                        .toggleStep(step.id),
                    controlAffinity: ListTileControlAffinity.trailing,
                    secondary: CircleAvatar(
                      backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                      child: Text(
                        '${step.stepNumber}',
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                    title: Text(step.title, style: textTheme.titleMedium),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(step.summary, style: textTheme.bodySmall),
                        const SizedBox(height: 4),
                        Text(
                          'Tip: ${step.tip}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.lg),
              // Required details
              const SectionHeader(title: 'Required Details & Documents'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < _requiredDetails.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _requiredDetails[i],
                              style: textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                      if (i < _requiredDetails.length - 1)
                        const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Official links
              const SectionHeader(title: 'Official Links & Helpline'),
              for (final link in _officialLinks) ...[
                AppCard(
                  onTap: () => _copy(context, link.title, link.value),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.12),
                        child: Icon(link.icon,
                            color: colorScheme.primary, size: 20),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(link.title, style: textTheme.titleMedium),
                            Text(link.description, style: textTheme.bodySmall),
                            const SizedBox(height: 2),
                            Text(
                              link.value,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Copy',
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        onPressed: () => _copy(context, link.title, link.value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Back to Home Dashboard',
                icon: Icons.home_rounded,
                onPressed: () => context.go('/home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
