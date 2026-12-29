import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';

class _ServiceItem {
  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.details,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String statusLabel;
  final List<String> details;
}

const List<_ServiceItem> _services = [
  _ServiceItem(
    icon: Icons.app_registration_rounded,
    title: 'Voter Registration Guide',
    subtitle: 'Step-by-step enrollment for new and relocating voters.',
    statusLabel: 'Guide',
    details: [
      'Prepare valid identity and address proof',
      'Submit enrollment form online or at local office',
      'Track your verification reference number',
    ],
  ),
  _ServiceItem(
    icon: Icons.verified_user_rounded,
    title: 'Eligibility Checker',
    subtitle: 'Verify minimum age, citizenship, and residency rules.',
    statusLabel: 'Check',
    details: [
      'Must meet the legal minimum voting age',
      'Must be an eligible citizen of the constituency',
      'Active residency in your registered ward',
    ],
  ),
  _ServiceItem(
    icon: Icons.location_on_rounded,
    title: 'Polling Station Locator',
    subtitle: 'Know what to bring and how to locate your booth.',
    statusLabel: 'Locator',
    details: [
      'Carry an accepted photo ID on polling day',
      'Check booth timing and accessibility options',
      'Review constituency boundary updates in advance',
    ],
  ),
  _ServiceItem(
    icon: Icons.folder_copy_rounded,
    title: 'Required Documents',
    subtitle: 'Identity, age & address proofs with exportable checklist.',
    statusLabel: 'Docs',
    details: [
      'Identity Proof: Aadhaar, Passport, PAN, Driving License',
      'Age Proof: Birth Certificate, 10th Certificate, Passport',
      'Address Proof: Utility Bill, Bank Passbook, Rent Deed',
    ],
  ),
  _ServiceItem(
    icon: Icons.account_balance_rounded,
    title: 'Election Information',
    subtitle: 'Election types, democratic systems & polling guidelines.',
    statusLabel: 'Info',
    details: [
      'General, State, Local Body, and By-Elections explained',
      'FPTP, Parliamentary Democracy & Secret Ballot overview',
      'Voter responsibilities and Model Code of Conduct guidelines',
    ],
  ),
  _ServiceItem(
    icon: Icons.help_outline_rounded,
    title: 'FAQs & Help',
    subtitle: 'Quick searchable answers for common voter questions.',
    statusLabel: 'FAQ',
    details: [
      'Registration, eligibility, Voter ID, documents & polling day',
      'Expandable plain-language answers',
      'Built-in keyword search & category filtering',
    ],
  ),
  _ServiceItem(
    icon: Icons.auto_stories_rounded,
    title: 'Voter Awareness Library',
    subtitle: 'Democratic articles, responsible voting & illustrated guides.',
    statusLabel: 'Learn',
    details: [
      'Why every vote matters & informed choice tips',
      'Secret ballot, EVM & VVPAT explained simply',
      'Spotting misinformation & inclusive voting guides',
    ],
  ),
  _ServiceItem(
    icon: Icons.quiz_rounded,
    title: 'Voter Knowledge Quiz',
    subtitle: 'Interactive quizzes with scores, explanations & progress.',
    statusLabel: 'Quiz',
    details: [
      'Easy, Medium, and Hard difficulty levels',
      'Instant answer explanations & scoring',
      'Saved learning mastery & best scores',
    ],
  ),
  _ServiceItem(
    icon: Icons.bookmarks_rounded,
    title: 'Saved Bookmarks',
    subtitle: 'Manage your saved articles, guides & voter resources.',
    statusLabel: 'Saved',
    details: [
      'Save key voter awareness articles offline',
      'Filter bookmarks by category',
      'Remove or undo saved items anytime',
    ],
  ),
  _ServiceItem(
    icon: Icons.description_rounded,
    title: 'Voter ID (EPIC) Hub',
    subtitle: 'Card info, corrections, and official status links.',
    statusLabel: 'EPIC',
    details: [
      'Save your EPIC number for quick offline reference',
      'Review Form 6 new issuance & Form 8 correction steps',
      'Copy official status-checking and e-EPIC download links',
    ],
  ),
];

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  void _showServiceSheet(BuildContext context, _ServiceItem item) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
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
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
                  child: Icon(item.icon, color: colorScheme.primary),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(item.title, style: textTheme.titleLarge),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(item.subtitle, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),
            for (final step in item.details) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: AppColors.primaryBlue,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(step, style: textTheme.bodyLarge)),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isWide = ResponsiveLayout.isWide(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.grid_view_rounded, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            const Text('Voter Services'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search_rounded),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Available Services'),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 2 : 1,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 120,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _services.length,
                itemBuilder: (context, index) {
                  final item = _services[index];
                  return AppCard(
                    onTap: () {
                      if (item.title == 'Eligibility Checker') {
                        context.push('/eligibility');
                      } else if (item.title == 'Voter Registration Guide') {
                        context.push('/registration-guide');
                      } else if (item.title == 'Voter ID (EPIC) Hub') {
                        context.push('/voter-id');
                      } else if (item.title == 'Required Documents') {
                        context.push('/documents');
                      } else if (item.title == 'Election Information') {
                        context.push('/election-info');
                      } else if (item.title == 'Polling Station Locator') {
                        context.push('/polling-station');
                      } else if (item.title == 'FAQs & Help') {
                        context.push('/faq');
                      } else if (item.title == 'Voter Awareness Library') {
                        context.push('/awareness');
                      } else if (item.title == 'Voter Knowledge Quiz') {
                        context.push('/quiz');
                      } else if (item.title == 'Saved Bookmarks') {
                        context.push('/bookmarks');
                      } else {
                        _showServiceSheet(context, item);
                      }
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: Icon(item.icon, color: colorScheme.primary),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: textTheme.titleMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.subtitle,
                                style: textTheme.bodySmall,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
