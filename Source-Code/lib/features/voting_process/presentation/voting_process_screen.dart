import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';

class _VotingStep {
  const _VotingStep({
    required this.number,
    required this.title,
    required this.description,
    required this.tip,
    required this.icon,
  });

  final int number;
  final String title;
  final String description;
  final String tip;
  final IconData icon;
}

const List<_VotingStep> _steps = [
  _VotingStep(
    number: 1,
    title: 'Reach Your Polling Station',
    description:
        'Check your assigned booth location and polling hours in advance, then join the designated voter queue.',
    tip: 'Arriving early helps avoid long queues during peak hours.',
    icon: Icons.location_on_rounded,
  ),
  _VotingStep(
    number: 2,
    title: 'Identity Verification',
    description:
        'Show your Voter ID (EPIC) or an approved government photo ID to the First Polling Officer to confirm your name on the roll.',
    tip: 'Keep your ID ready in hand before reaching the desk.',
    icon: Icons.badge_rounded,
  ),
  _VotingStep(
    number: 3,
    title: 'Ink Mark & Register',
    description:
        'The Second Polling Officer applies indelible ink on your left index finger and records your signature or thumbprint.',
    tip: 'This safeguard ensures every voter casts only one ballot.',
    icon: Icons.touch_app_rounded,
  ),
  _VotingStep(
    number: 4,
    title: 'Receive Voting Slip',
    description:
        'Collect your official slip from the officer and hand it over to the Third Polling Officer stationed near the booth.',
    tip: 'Wait for the officer to enable the voting machine.',
    icon: Icons.receipt_long_rounded,
  ),
  _VotingStep(
    number: 5,
    title: 'Cast Your Secret Vote',
    description:
        'Enter the private voting compartment, press the button next to your preferred candidate (or NOTA), and hear the confirmation beep.',
    tip: 'Your choice is strictly confidential and protected.',
    icon: Icons.how_to_vote_rounded,
  ),
  _VotingStep(
    number: 6,
    title: 'Verify & Exit',
    description:
        'Check the VVPAT slip displayed briefly inside the transparent window to confirm your vote, then exit the booth calmly.',
    tip: 'Thank you for making your voice count!',
    icon: Icons.verified_rounded,
  ),
];

const List<String> _dos = [
  'Carry a valid EPIC or approved photo ID',
  'Follow queue etiquette and polling staff guidance',
  'Keep mobile phones switched off or on silent',
  'Check VVPAT confirmation before leaving',
];

const List<String> _donts = [
  'Do not carry campaign flyers or party symbols',
  'Do not take photos or videos inside the booth',
  'Do not try to vote on behalf of someone else',
  'Do not share unverified rumors at the station',
];

class VotingProcessScreen extends StatelessWidget {
  const VotingProcessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isWide = ResponsiveLayout.isWide(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Voting Process'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero banner
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Polling Day Guide',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'A simple 6-step walkthrough from entering the polling station to casting your secret ballot.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Illustrated step-by-step timeline
              const SectionHeader(title: 'Step-by-Step Voting Flow'),
              for (int i = 0; i < _steps.length; i++) ...[
                _VotingStepCard(
                  step: _steps[i],
                  showConnector: i < _steps.length - 1,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.lg),
              // Polling day do's and don'ts
              const SectionHeader(title: 'Polling Day Instructions'),
              if (isWide)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _InstructionCard(
                        title: "Do's",
                        icon: Icons.check_circle_rounded,
                        color: AppColors.success,
                        items: _dos,
                      ),
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _InstructionCard(
                        title: "Don'ts",
                        icon: Icons.cancel_rounded,
                        color: AppColors.error,
                        items: _donts,
                      ),
                    ),
                  ],
                )
              else ...[
                const _InstructionCard(
                  title: "Do's",
                  icon: Icons.check_circle_rounded,
                  color: AppColors.success,
                  items: _dos,
                ),
                const SizedBox(height: AppSpacing.sm),
                const _InstructionCard(
                  title: "Don'ts",
                  icon: Icons.cancel_rounded,
                  color: AppColors.error,
                  items: _donts,
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'View Election Guidelines',
                icon: Icons.account_balance_rounded,
                onPressed: () => context.push('/election-info'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VotingStepCard extends StatelessWidget {
  const _VotingStepCard({
    required this.step,
    required this.showConnector,
  });

  final _VotingStep step;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: AppColors.heroGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(step.icon, color: Colors.white, size: 24),
              ),
              if (showConnector)
                Container(
                  width: 2,
                  height: 28,
                  margin: const EdgeInsets.only(top: 6),
                  color: colorScheme.primary.withValues(alpha: 0.25),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STEP ${step.number}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(step.title, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(step.description, style: textTheme.bodyMedium),
                const SizedBox(height: 6),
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
        ],
      ),
    );
  }
}

class _InstructionCard extends StatelessWidget {
  const _InstructionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (int i = 0; i < items.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.circle, size: 6, color: color),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(items[i], style: textTheme.bodyMedium)),
              ],
            ),
            if (i < items.length - 1) const SizedBox(height: AppSpacing.xs),
          ],
        ],
      ),
    );
  }
}
