import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/eligibility_controller.dart';

class EligibilityScreen extends ConsumerWidget {
  const EligibilityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(eligibilityControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isWide = ResponsiveLayout.isWide(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Voter Eligibility'),
        actions: [
          if (state.checkedCount > 0)
            TextButton(
              onPressed: () =>
                  ref.read(eligibilityControllerProvider.notifier).reset(),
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
              // Readiness hero card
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
                        color: state.isLikelyEligible
                            ? AppColors.success
                            : Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        state.isLikelyEligible
                            ? 'Ready to Register!'
                            : 'Interactive Self-Check',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      '${state.checkedCount} of ${state.totalCount} Requirements Met',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      state.isLikelyEligible
                          ? 'Great! You meet all core criteria in this checklist. Proceed to the Registration Guide.'
                          : 'Tap each requirement below to quickly verify your voter eligibility.',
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
              // Simple key guides
              const SectionHeader(title: 'Core Requirements Explained'),
              GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 3 : 1,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: isWide ? 140 : 96,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _GuideCard(
                    icon: Icons.cake_rounded,
                    title: 'Age (18+)',
                    text:
                        'You must be 18 or older on the qualifying date set for the election.',
                  ),
                  _GuideCard(
                    icon: Icons.flag_rounded,
                    title: 'Citizenship',
                    text:
                        'Eligible voters must hold recognized citizenship of the country.',
                  ),
                  _GuideCard(
                    icon: Icons.home_work_rounded,
                    title: 'Residency',
                    text:
                        'Register in the constituency where you ordinarily live and update if you move.',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Interactive checklist
              const SectionHeader(title: 'Eligibility Checklist'),
              for (final item in kEligibilityRequirements) ...[
                AppCard(
                  onTap: () => ref
                      .read(eligibilityControllerProvider.notifier)
                      .toggle(item.id),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: CheckboxListTile(
                    value: state.checkedIds.contains(item.id),
                    onChanged: (_) => ref
                        .read(eligibilityControllerProvider.notifier)
                        .toggle(item.id),
                    controlAffinity: ListTileControlAffinity.trailing,
                    secondary: CircleAvatar(
                      backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                      child: Icon(item.icon,
                          color: colorScheme.primary, size: 20),
                    ),
                    title: Text(item.title, style: textTheme.titleMedium),
                    subtitle: Text(
                      '${item.category} · ${item.description}',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: 'Continue to Voter Services',
                icon: Icons.arrow_forward_rounded,
                onPressed: () => context.go('/services'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: colorScheme.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(title, style: textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            text,
            style: textTheme.bodySmall,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
