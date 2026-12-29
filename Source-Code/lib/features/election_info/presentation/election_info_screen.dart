import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';

class _TopicItem {
  const _TopicItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

const List<_TopicItem> _electionTypes = [
  _TopicItem(
    icon: Icons.account_balance_rounded,
    title: 'General Elections',
    description:
        'Held nationwide to elect Members of Parliament who form the central government.',
  ),
  _TopicItem(
    icon: Icons.location_city_rounded,
    title: 'State Assembly Elections',
    description:
        'Held in individual states to elect representatives to the state legislative assembly.',
  ),
  _TopicItem(
    icon: Icons.groups_rounded,
    title: 'Local Body Elections',
    description:
        'Elect city councilors, mayors, and panchayat leaders managing local civic services.',
  ),
  _TopicItem(
    icon: Icons.event_repeat_rounded,
    title: 'By-Elections',
    description:
        'Special elections conducted to fill a seat that becomes vacant between regular cycles.',
  ),
];

const List<_TopicItem> _democraticSystems = [
  _TopicItem(
    icon: Icons.how_to_vote_rounded,
    title: 'First-Past-The-Post (FPTP)',
    description:
        'Voters pick one candidate in their constituency; the candidate with the most votes wins.',
  ),
  _TopicItem(
    icon: Icons.balance_rounded,
    title: 'Parliamentary Democracy',
    description:
        'Citizens elect representatives who debate laws, oversee budgets, and form the executive.',
  ),
  _TopicItem(
    icon: Icons.lock_rounded,
    title: 'Secret Ballot',
    description:
        'Your vote is strictly confidential, protecting your freedom to choose without pressure.',
  ),
];

const List<String> _responsibilities = [
  'Verify your name on the electoral roll before election day.',
  'Research candidates, policies, and constituency priorities objectively.',
  'Cast your vote peacefully and encourage eligible family members to participate.',
  'Avoid sharing unverified rumors or misleading election information.',
  'Respect polling staff, fellow voters, and the final democratic outcome.',
];

const List<_TopicItem> _guidelines = [
  _TopicItem(
    icon: Icons.badge_rounded,
    title: 'Carry Accepted Photo ID',
    description:
        'Bring your EPIC card or an approved government photo ID to verify identity at the booth.',
  ),
  _TopicItem(
    icon: Icons.do_not_disturb_on_rounded,
    title: 'No Campaigning Near Booths',
    description:
        'Maintain silence and avoid party symbols, flyers, or slogans inside restricted booth zones.',
  ),
  _TopicItem(
    icon: Icons.phonelink_erase_rounded,
    title: 'Polling Booth Privacy',
    description:
        'Do not photograph or record inside the voting compartment so ballot secrecy stays protected.',
  ),
  _TopicItem(
    icon: Icons.gavel_rounded,
    title: 'Model Code of Conduct',
    description:
        'Official rules ensure fair campaigning, equal opportunity, and respectful public conduct.',
  ),
];

class ElectionInfoScreen extends StatelessWidget {
  const ElectionInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isWide = ResponsiveLayout.isWide(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Election Information'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 860,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero card
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Understanding Elections',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Learn how elections work, how democratic systems protect your vote, and what guidelines apply on polling day.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Election Types
              const SectionHeader(title: 'Election Types'),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 2 : 1,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 156,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _electionTypes.length,
                itemBuilder: (context, index) =>
                    _TopicCard(item: _electionTypes[index]),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Democratic Systems
              const SectionHeader(title: 'Democratic Systems'),
              for (final item in _democraticSystems) ...[
                _TopicCard(item: item),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.md),
              // Voter Responsibilities
              const SectionHeader(title: 'Voter Responsibilities'),
              AppCard(
                child: Column(
                  children: [
                    for (int i = 0; i < _responsibilities.length; i++) ...[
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
                              _responsibilities[i],
                              style: textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                      if (i < _responsibilities.length - 1)
                        const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Important Election Guidelines
              const SectionHeader(title: 'Important Election Guidelines'),
              for (final item in _guidelines) ...[
                _TopicCard(item: item),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({required this.item});

  final _TopicItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.title, style: textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  item.description,
                  style: textTheme.bodySmall,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
