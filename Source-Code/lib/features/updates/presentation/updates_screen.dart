import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';

class ElectionUpdate {
  const ElectionUpdate({
    required this.title,
    required this.summary,
    required this.category,
    required this.dateLabel,
    required this.icon,
  });

  final String title;
  final String summary;
  final String category;
  final String dateLabel;
  final IconData icon;
}

const List<ElectionUpdate> kElectionUpdates = [
  ElectionUpdate(
    title: 'Voter Roll Verification Window Open',
    summary:
        'Review your name, address, and constituency details before the final electoral roll is published.',
    category: 'Deadlines',
    dateLabel: 'Updated Today',
    icon: Icons.event_available_rounded,
  ),
  ElectionUpdate(
    title: 'First-Time Voter Awareness Drive',
    summary:
        'Community workshops are running this week to help newly eligible citizens complete registration smoothly.',
    category: 'Awareness',
    dateLabel: '2 days ago',
    icon: Icons.campaign_rounded,
  ),
  ElectionUpdate(
    title: 'Carry Accepted Photo ID on Polling Day',
    summary:
        'Remember to bring a valid government-issued photo ID card when visiting your assigned polling booth.',
    category: 'Reminders',
    dateLabel: '5 days ago',
    icon: Icons.badge_rounded,
  ),
  ElectionUpdate(
    title: 'Accessible Voting Support Available',
    summary:
        'Priority lanes, ramps, and assistance desks are arranged for senior citizens and voters with disabilities.',
    category: 'Awareness',
    dateLabel: '1 week ago',
    icon: Icons.accessible_rounded,
  ),
];

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  static const _categories = ['All', 'Deadlines', 'Awareness', 'Reminders'];
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = _selectedCategory == 'All'
        ? kElectionUpdates
        : kElectionUpdates
            .where((u) => u.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.notifications_active_rounded,
                color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            const Text('Important Updates'),
          ],
        ),
        actions: [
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
              SectionHeader(title: '$_selectedCategory Announcements'),
              for (final item in filtered) ...[
                AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.12),
                        child: Icon(item.icon, color: colorScheme.primary),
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
                                    color: AppColors.primaryBlue
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    item.category,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(item.dateLabel, style: textTheme.bodySmall),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(item.title, style: textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(item.summary, style: textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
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
