import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/bookmarks_controller.dart';

class BookmarksScreen extends ConsumerStatefulWidget {
  const BookmarksScreen({super.key});

  @override
  ConsumerState<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends ConsumerState<BookmarksScreen> {
  String _selectedCategory = 'All';

  Future<void> _confirmClearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Bookmarks'),
        content: const Text(
          'Remove all saved voter awareness items from your bookmarks?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(bookmarksControllerProvider.notifier).clearAll();
    if (!mounted) return;
    setState(() => _selectedCategory = 'All');
  }

  Future<void> _removeWithUndo(BookmarkItem item) async {
    await ref.read(bookmarksControllerProvider.notifier).remove(item.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed "${item.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () =>
              ref.read(bookmarksControllerProvider.notifier).restore(item),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(bookmarksControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final categories = <String>{
      'All',
      ...bookmarks.map((b) => b.category),
    }.toList();

    final effectiveCategory =
        categories.contains(_selectedCategory) ? _selectedCategory : 'All';

    final filtered = effectiveCategory == 'All'
        ? bookmarks
        : bookmarks.where((b) => b.category == effectiveCategory).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Saved Bookmarks'),
        actions: [
          if (bookmarks.isNotEmpty)
            TextButton(
              onPressed: _confirmClearAll,
              child: const Text('Clear All'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Summary hero card
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookmarks.isEmpty
                          ? 'Your Reading List'
                          : '${bookmarks.length} Saved Item${bookmarks.length == 1 ? '' : 's'}',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Save articles, voter guides, and key election resources for quick offline access.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (categories.length > 2) ...[
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final category in categories) ...[
                        ChoiceChip(
                          label: Text(category),
                          selected: effectiveCategory == category,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = category),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              if (filtered.isEmpty)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppEmptyState(
                    icon: Icons.bookmark_border_rounded,
                    title: 'No bookmarks saved yet',
                    subtitle:
                        'Tap the bookmark icon on articles in the Voter Awareness Library to save them here.',
                    actionLabel: 'Browse Awareness',
                    onAction: () => context.push('/awareness'),
                  ),
                )
              else ...[
                SectionHeader(
                  title:
                      '${filtered.length} Bookmark${filtered.length == 1 ? '' : 's'}',
                ),
                for (final item in filtered) ...[
                  AppCard(
                    onTap: () => context.push(item.route),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              colorScheme.primary.withValues(alpha: 0.12),
                          child: Icon(
                            Icons.bookmark_rounded,
                            color: colorScheme.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBlue
                                      .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  item.category,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(item.title, style: textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text(item.subtitle, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Remove bookmark',
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => _removeWithUndo(item),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
