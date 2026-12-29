import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../data/onboarding_controller.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.badge,
    required this.icon,
    required this.title,
    required this.description,
    required this.highlights,
  });

  final String badge;
  final IconData icon;
  final String title;
  final String description;
  final List<String> highlights;
}

const List<_OnboardingPageData> _pages = [
  _OnboardingPageData(
    badge: 'STEP 1 OF 4',
    icon: Icons.campaign_rounded,
    title: 'Voter Awareness',
    description:
        'Stay informed on how elections shape your community and make confident decisions on polling day.',
    highlights: [
      'Understand key election dates & phases',
      'Learn how local and national voting works',
      'Explore unbiased civic facts in one place',
    ],
  ),
  _OnboardingPageData(
    badge: 'STEP 2 OF 4',
    icon: Icons.app_registration_rounded,
    title: 'Simple Registration',
    description:
        'Follow a clear, step-by-step guide to enroll as a voter, update your address, and keep details accurate.',
    highlights: [
      'Checklist of required documents',
      'Guidance for first-time voter enrollment',
      'Quick tips to verify your voter status',
    ],
  ),
  _OnboardingPageData(
    badge: 'STEP 3 OF 4',
    icon: Icons.verified_user_rounded,
    title: 'Check Eligibility',
    description:
        'Quickly confirm whether you meet age, citizenship, and residency requirements before heading to the polls.',
    highlights: [
      'Minimum voting age requirement check',
      'Residency & constituency guidance',
      'Clear next steps if you need updates',
    ],
  ),
  _OnboardingPageData(
    badge: 'STEP 4 OF 4',
    icon: Icons.auto_awesome_rounded,
    title: 'Electra Benefits',
    description:
        'Built for clarity and speed so every citizen can engage with elections confidently — online or offline.',
    highlights: [
      'Offline-ready local notes & checklists',
      'Clean blue & white accessible design',
      'Works seamlessly on phone, tablet & web',
    ],
  ),
];

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(onboardingCompletedProvider.notifier).completeOnboarding();
    if (!mounted) return;
    context.go('/login');
  }

  void _next() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _back() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isLastPage = _currentIndex == _pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveLayout(
          maxWidth: 680,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Column(
            children: [
              // Top bar
              Row(
                children: [
                  Icon(Icons.how_to_vote_rounded, color: colorScheme.primary),
                  const SizedBox(width: AppSpacing.xs),
                  Text('Electra', style: textTheme.titleLarge),
                  const Spacer(),
                  if (!isLastPage)
                    TextButton(
                      onPressed: _finish,
                      child: const Text('Skip'),
                    ),
                ],
              ),
              // PageView content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                  itemBuilder: (context, index) =>
                      _OnboardingSlide(data: _pages[index]),
                ),
              ),
              // Dot indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pages.length, (index) {
                  final active = index == _currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: active ? 28 : 8,
                    decoration: BoxDecoration(
                      color: active
                          ? colorScheme.primary
                          : colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Navigation actions
              Row(
                children: [
                  if (_currentIndex > 0) ...[
                    Expanded(
                      child: AppButton(
                        label: 'Back',
                        icon: Icons.arrow_back_rounded,
                        outlined: true,
                        onPressed: _back,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: isLastPage ? 'Get Started' : 'Next',
                      icon: isLastPage
                          ? Icons.check_rounded
                          : Icons.arrow_forward_rounded,
                      onPressed: _next,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Blue gradient illustration card
          Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.18),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    data.badge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  width: 84,
                  height: 84,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    data.icon,
                    size: 44,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            data.title,
            style: textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            data.description,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: Column(
              children: [
                for (int i = 0; i < data.highlights.length; i++) ...[
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          data.highlights[i],
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                  if (i < data.highlights.length - 1)
                    const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
