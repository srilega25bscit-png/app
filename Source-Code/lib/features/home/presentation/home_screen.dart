import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/notes_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final notesAsync = ref.watch(notesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Project Setup Ready',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Riverpod · GoRouter · Drift (SQLite) · SharedPreferences · Material 3',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Local Notes (Offline-First Backend)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          notesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Text('Database error: $err'),
            data: (notes) {
              if (notes.isEmpty) {
                return const Card(
                  child: ListTile(
                    leading: Icon(Icons.storage_outlined),
                    title: Text('No records yet'),
                    subtitle: Text('Tap + to insert a sample record into SQLite.'),
                  ),
                );
              }
              return Column(
                children: [
                  for (final note in notes)
                    Card(
                      child: ListTile(
                        title: Text(note.title),
                        subtitle:
                            note.content.isNotEmpty ? Text(note.content) : null,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => ref
                              .read(notesRepositoryProvider)
                              .deleteNote(note.id),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ref.read(notesRepositoryProvider).addNote(
              title: 'Sample Entry ${DateTime.now().second}',
              content: 'Stored offline with Drift / SQLite',
            ),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}
