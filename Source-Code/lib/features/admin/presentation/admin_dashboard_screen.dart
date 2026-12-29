import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/admin_controller.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  AdminContentType _activeType = AdminContentType.faq;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openEditor({AdminContentItem? existing}) async {
    final titleController = TextEditingController(text: existing?.title ?? '');
    final categoryController =
        TextEditingController(text: existing?.category ?? 'General');
    final bodyController = TextEditingController(text: existing?.body ?? '');
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          existing == null
              ? 'New ${_activeType.singular}'
              : 'Edit ${_activeType.singular}',
        ),
        content: SizedBox(
          width: 440,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title / Question',
                    ),
                    validator: (v) => (v ?? '').trim().isEmpty
                        ? 'Title is required'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: categoryController,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: bodyController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Content / Answer',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) => (v ?? '').trim().isEmpty
                        ? 'Content is required'
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(context).pop(true);
              }
            },
            child: Text(existing == null ? 'Publish' : 'Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final notifier = ref.read(adminControllerProvider.notifier);
      if (existing == null) {
        await notifier.addItem(
          type: _activeType,
          title: titleController.text,
          body: bodyController.text,
          category: categoryController.text,
        );
      } else {
        await notifier.updateItem(
          id: existing.id,
          title: titleController.text,
          body: bodyController.text,
          category: categoryController.text,
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              existing == null
                  ? '${_activeType.singular} added successfully'
                  : '${_activeType.singular} updated successfully',
            ),
          ),
        );
      }
    }

    titleController.dispose();
    categoryController.dispose();
    bodyController.dispose();
  }

  Future<void> _deleteWithUndo(AdminContentItem item) async {
    await ref.read(adminControllerProvider.notifier).deleteItem(item.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${item.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () =>
              ref.read(adminControllerProvider.notifier).restoreItem(item),
        ),
      ),
    );
  }

  Future<void> _logout() async {
    await ref.read(adminControllerProvider.notifier).logout();
    if (!mounted) return;
    context.go('/settings');
  }

  @override
  Widget build(BuildContext context) {
    final adminState = ref.watch(adminControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isWide = ResponsiveLayout.isWide(context);

    if (!adminState.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_rounded,
                      size: 48, color: colorScheme.primary),
                  const SizedBox(height: AppSpacing.md),
                  Text('Admin Sign-In Required', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Please authenticate to manage FAQs, articles, announcements, and voter information.',
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: 'Go to Admin Sign In',
                    icon: Icons.login_rounded,
                    onPressed: () => context.go('/admin/login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final typeItems = adminState.itemsFor(_activeType);
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? typeItems
        : typeItems.where((i) {
            return i.title.toLowerCase().contains(q) ||
                i.body.toLowerCase().contains(q) ||
                i.category.toLowerCase().contains(q);
          }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/settings'),
        ),
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Sign Out Admin',
            icon: const Icon(Icons.logout_rounded),
            onPressed: _logout,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(),
        icon: const Icon(Icons.add_rounded),
        label: Text('Add ${_activeType.singular}'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          maxWidth: 920,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Overview hero banner
              AppCard(
                gradient: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Content Management',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          adminState.adminEmail ?? '',
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      '${adminState.items.length} Managed Entries',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Create, edit, and organize FAQs, articles, announcements, and voter information.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Summary count grid
              GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 4 : 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 96,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final type in AdminContentType.values)
                    AppCard(
                      onTap: () => setState(() => _activeType = type),
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Icon(
                                type.icon,
                                size: 18,
                                color: _activeType == type
                                    ? colorScheme.primary
                                    : colorScheme.onSurfaceVariant,
                              ),
                              const Spacer(),
                              Text(
                                '${adminState.itemsFor(type).length}',
                                style: textTheme.titleLarge?.copyWith(
                                  color: colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            type.label,
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: _activeType == type
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Section filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final type in AdminContentType.values) ...[
                      ChoiceChip(
                        avatar: Icon(type.icon, size: 16),
                        label: Text(type.label),
                        selected: _activeType == type,
                        onSelected: (_) => setState(() => _activeType = type),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Filter ${_activeType.label.toLowerCase()}...',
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
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title:
                    '${_activeType.label} (${filtered.length})',
                trailing: TextButton.icon(
                  onPressed: () => _openEditor(),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('New'),
                ),
              ),
              if (filtered.isEmpty)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppEmptyState(
                    icon: _activeType.icon,
                    title: 'No ${_activeType.label.toLowerCase()} found',
                    subtitle:
                        'Add a new entry or clear your search filter.',
                    actionLabel: 'Add ${_activeType.singular}',
                    onAction: () => _openEditor(),
                  ),
                )
              else
                for (final item in filtered) ...[
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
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
                            const SizedBox(width: AppSpacing.sm),
                            Text(item.updatedAt, style: textTheme.bodySmall),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Edit',
                              icon: const Icon(Icons.edit_outlined, size: 20),
                              onPressed: () => _openEditor(existing: item),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 20,
                                color: AppColors.error,
                              ),
                              onPressed: () => _deleteWithUndo(item),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(item.title, style: textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(item.body, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
