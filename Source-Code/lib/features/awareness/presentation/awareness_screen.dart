import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../../bookmarks/data/bookmarks_controller.dart';

enum AwarenessCategory {
  articles('Articles', Icons.menu_book_rounded),
  responsible('Responsible Voting', Icons.volunteer_activism_rounded),
  guides('Guides', Icons.school_rounded);

  const AwarenessCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class AwarenessContent {
  const AwarenessContent({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.readTime,
    required this.icon,
    required this.body,
    required this.takeaways,
  });

  final String title;
  final String subtitle;
  final AwarenessCategory category;
  final String readTime;
  final IconData icon;
  final String body;
  final List<String> takeaways;
}

const List<AwarenessContent> kAwarenessItems = [
  AwarenessContent(
    title: 'Why Every Single Vote Matters',
    subtitle: 'How citizen turnout shapes local roads, schools, and policies.',
    category: AwarenessCategory.articles,
    readTime: '3 min read',
    icon: Icons.how_to_vote_rounded,
    body:
        'In a democracy, elections decide who represents your community on healthcare, education, infrastructure, and public safety. Many local and assembly contests are decided by narrow margins—meaning every informed vote carries real power.',
    takeaways: [
      'Local elections directly impact daily civic services',
      'High voter turnout strengthens public accountability',
      'First-time voters help shape long-term national priorities',
    ],
  ),
  AwarenessContent(
    title: 'The Power of an Informed Choice',
    subtitle: 'Simple ways to evaluate candidates and party manifestos.',
    category: AwarenessCategory.responsible,
    readTime: '4 min read',
    icon: Icons.fact_check_rounded,
    body:
        'Responsible voting starts before polling day. Compare candidate backgrounds, published manifestos, and track records on issues that matter most to your constituency. Rely on verified public records rather than forwarded rumors.',
    takeaways: [
      'Check official candidate affidavits and disclosures',
      'Verify news from trusted, neutral civic sources',
      'Focus on policies, integrity, and local track record',
    ],
  ),
  AwarenessContent(
    title: 'Understanding Secret Ballot & EVM/VVPAT',
    subtitle: 'How technology safeguards privacy and transparency in voting.',
    category: AwarenessCategory.guides,
    readTime: '3 min read',
    icon: Icons.lock_rounded,
    body:
        'Every voter casts their choice inside a private voting compartment. Electronic Voting Machines (EVMs) work together with Voter Verifiable Paper Audit Trail (VVPAT) units so you can visually confirm your vote was recorded accurately without revealing your identity.',
    takeaways: [
      'Your ballot choice remains strictly confidential',
      'VVPAT displays a confirmation slip for ~7 seconds',
      'No personal identity is linked to the vote recorded',
    ],
  ),
  AwarenessContent(
    title: 'Spotting Election Misinformation',
    subtitle: 'Stay vigilant against fake messages and unverified claims.',
    category: AwarenessCategory.responsible,
    readTime: '2 min read',
    icon: Icons.shield_rounded,
    body:
        'Before forwarding any election date, rule change, or viral video, pause and cross-check it with official Election Commission channels (eci.gov.in or Helpline 1950). Stopping rumors protects a peaceful, fair election.',
    takeaways: [
      'Pause before sharing sensational headlines',
      'Confirm election schedules on official portals only',
      'Report misleading polling notices to official channels',
    ],
  ),
  AwarenessContent(
    title: 'First-Time Voter Quick Guide',
    subtitle: 'A beginner’s roadmap from turning 18 to casting your first ballot.',
    category: AwarenessCategory.guides,
    readTime: '3 min read',
    icon: Icons.school_rounded,
    body:
        'Turning 18 unlocks your constitutional right to vote. Start by confirming eligibility, submitting Form 6 with required proof, saving your reference number, checking your booth assignment, and visiting the polling station on election day.',
    takeaways: [
      'Enroll early using Form 6 on voters.eci.gov.in',
      'Verify your name on the electoral roll before voting day',
      'Bring your e-EPIC or approved photo ID to the booth',
    ],
  ),
  AwarenessContent(
    title: 'Inclusive & Accessible Democracy',
    subtitle: 'Special support for senior citizens, youth, and PwD voters.',
    category: AwarenessCategory.articles,
    readTime: '3 min read',
    icon: Icons.accessible_rounded,
    body:
        'A healthy democracy includes everyone. Polling stations provide wheelchair ramps, priority queues for senior citizens, Braille-enabled ballot guides, and volunteer assistance desks so every eligible citizen can vote with dignity.',
    takeaways: [
      'Ramps and priority lanes are provided at booths',
      'Assistive guides support visually impaired voters',
      'Encourage friends and elders in your neighborhood to vote',
    ],
  ),
];

class AwarenessScreen extends ConsumerStatefulWidget {
  const AwarenessScreen({super.key});

  @override
  ConsumerState<AwarenessScreen> createState() => _AwarenessScreenState();
}

class _AwarenessScreenState extends ConsumerState<AwarenessScreen> {
  AwarenessCategory? _selectedCategory;

  BookmarkItem _toBookmark(AwarenessContent item) => BookmarkItem(
        id: 'awareness_${item.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}',
        title: item.title,
        subtitle: item.subtitle,
        category: item.category.label,
        route: '/awareness',
      );

  Future<void> _toggleBookmark(AwarenessContent item) async {
    final added = await ref
        .read(bookmarksControllerProvider.notifier)
        .toggle(_toBookmark(item));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          added ? 'Saved to bookmarks' : 'Removed from bookmarks',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openArticle(AwarenessContent item) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.72,
        minChildSize: 0.45,
        maxChildSize: 0.92,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Illustrated header banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                decoration: BoxDecoration(
                  gradient: AppColors.heroGradient,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        item.icon,
                        size: 32,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      '${item.category.label} · ${item.readTime}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(item.title, style: textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(item.body, style: textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.lg),
              Text('KEY TAKEAWAYS', style: textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              for (final point in item.takeaways) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(child: Text(point, style: textTheme.bodyMedium)),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isWide = ResponsiveLayout.isWide(context);

    final filtered = _selectedCategory == null
        ? kAwarenessItems
        : kAwarenessItems
            .where((item) => item.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Voter Awareness'),
        actions: [
          IconButton(
            tooltip: 'Saved Bookmarks',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => context.push('/bookmarks'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 880,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Illustrated hero card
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
                            'Learn. Participate. Lead.',
                            style: textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Explore illustrated civic articles, responsible voting tips, and beginner-friendly election guides.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Category filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    for (final category in AwarenessCategory.values) ...[
                      ChoiceChip(
                        avatar: Icon(category.icon, size: 16),
                        label: Text(category.label),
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
                title:
                    '${filtered.length} Educational Resource${filtered.length == 1 ? '' : 's'}',
              ),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 2 : 1,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 158,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  final bookmark = _toBookmark(item);
                  final isSaved = ref
                      .watch(bookmarksControllerProvider)
                      .any((b) => b.id == bookmark.id);
                  return AppCard(
                    onTap: () => _openArticle(item),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                gradient: AppColors.heroGradient,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.icon,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.category.label,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(item.readTime,
                                      style: textTheme.bodySmall),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: isSaved ? 'Remove bookmark' : 'Bookmark',
                              icon: Icon(
                                isSaved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: colorScheme.primary,
                              ),
                              onPressed: () => _toggleBookmark(item),
                            ),
                          ],
                        ),
                        Column(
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
