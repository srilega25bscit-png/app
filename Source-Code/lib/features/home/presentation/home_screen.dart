import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../../../core/widgets/section_header.dart';
import '../data/notes_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _addSampleNote(WidgetRef ref) {
    ref.read(notesRepositoryProvider).addNote(
          title: 'Sample Entry ${DateTime.now().second}',
          content: 'Stored offline with Drift / SQLite',
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final notesAsync = ref.watch(notesStreamProvider);
    final isWide = ResponsiveLayout.isWide(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.apps_rounded, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            const Text('Home'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Blue & White Material 3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Project Setup Ready',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Riverpod · GoRouter · Drift (SQLite) · SharedPreferences · Responsive UI',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Quick Overview'),
              GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 3 : 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 112,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _StatTile(
                    icon: Icons.palette_rounded,
                    label: 'Theme',
                    value: 'Blue & White',
                  ),
                  _StatTile(
                    icon: Icons.storage_rounded,
                    label: 'Backend',
                    value: 'Offline SQLite',
                  ),
                  _StatTile(
                    icon: Icons.devices_rounded,
                    label: 'Layout',
                    value: 'Responsive',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title: 'Local Notes',
                trailing: TextButton.icon(
                  onPressed: () => _addSampleNote(ref),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add Entry'),
                ),
              ),
              notesAsync.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (err, _) => AppCard(
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: AppColors.error),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(child: Text('Database error: $err')),
                    ],
                  ),
                ),
                data: (notes) {
                  if (notes.isEmpty) {
                    return AppCard(
                      padding: EdgeInsets.zero,
                      child: AppEmptyState(
                        icon: Icons.storage_rounded,
                        title: 'No records yet',
                        subtitle:
                            'Tap Add Entry to store your first offline record in SQLite.',
                        actionLabel: 'Add Sample Note',
                        onAction: () => _addSampleNote(ref),
                      ),
                    );
                  }
                  return Column(
                    children: [
                      for (final note in notes) ...[
                        AppCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              backgroundColor:
                                  colorScheme.primary.withValues(alpha: 0.1),
                              child: Icon(
                                Icons.description_outlined,
                                color: colorScheme.primary,
                              ),
                            ),
                            title: Text(note.title, style: textTheme.titleMedium),
                            subtitle: note.content.isNotEmpty
                                ? Text(note.content, style: textTheme.bodyMedium)
                                : null,
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline_rounded),
                              onPressed: () => ref
                                  .read(notesRepositoryProvider)
                                  .deleteNote(note.id),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addSampleNote(ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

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
          Icon(icon, size: 22, color: colorScheme.primary),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: textTheme.bodySmall),
          Text(
            value,
            style: textTheme.titleMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
