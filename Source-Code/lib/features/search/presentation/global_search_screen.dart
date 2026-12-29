import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/search_data.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _searchController = TextEditingController();
  SearchCategory? _selectedCategory;
  String _query = '';

  static const _suggestions = [
    'Form 6',
    'EPIC',
    'Aadhaar',
    '1950',
    'Secret Ballot',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onEntryTap(SearchEntry entry) {
    if (entry.faqAnswer != null) {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(entry.title),
          content: Text(entry.faqAnswer!),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.push(entry.route);
              },
              child: const Text('Learn More'),
            ),
          ],
        ),
      );
      return;
    }
    context.push(entry.route);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final results = kGlobalSearchEntries.where((entry) {
      if (_selectedCategory != null && entry.category != _selectedCategory) {
        return false;
      }
      return entry.matches(_query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: const Text('Search Electra'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search input
              TextField(
                controller: _searchController,
                autofocus: false,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText:
                      'Search registration, eligibility, EPIC, documents, FAQs...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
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
                    for (final category in SearchCategory.values) ...[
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
              if (_query.isEmpty && _selectedCategory == null) ...[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('Popular:', style: textTheme.bodySmall),
                    for (final tag in _suggestions)
                      ActionChip(
                        label: Text(tag),
                        onPressed: () {
                          _searchController.text = tag;
                          setState(() => _query = tag);
                        },
                      ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title:
                    '${results.length} Result${results.length == 1 ? '' : 's'}',
              ),
              if (results.isEmpty)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppEmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No matching results',
                    subtitle:
                        'Try a broader keyword like Form 6, Aadhaar, or Eligibility.',
                    actionLabel: 'Clear Search',
                    onAction: () {
                      _searchController.clear();
                      setState(() {
                        _query = '';
                        _selectedCategory = null;
                      });
                    },
                  ),
                )
              else
                for (final entry in results) ...[
                  AppCard(
                    onTap: () => _onEntryTap(entry),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              colorScheme.primary.withValues(alpha: 0.12),
                          child: Icon(
                            entry.category.icon,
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
                                  entry.category.label,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(entry.title, style: textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text(entry.subtitle, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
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
