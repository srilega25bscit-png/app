import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';

const String _kBookmarksKey = 'saved_bookmarks_json';

class BookmarkItem {
  const BookmarkItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.route,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String route;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category,
        'route': route,
      };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) => BookmarkItem(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        subtitle: json['subtitle'] as String? ?? '',
        category: json['category'] as String? ?? 'Awareness',
        route: json['route'] as String? ?? '/awareness',
      );
}

final bookmarksControllerProvider =
    NotifierProvider<BookmarksController, List<BookmarkItem>>(
  BookmarksController.new,
);

class BookmarksController extends Notifier<List<BookmarkItem>> {
  @override
  List<BookmarkItem> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final raw = prefs.getString(_kBookmarksKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(BookmarkItem.fromJson)
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> _persist(List<BookmarkItem> items) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_kBookmarksKey, encoded);
  }

  bool isBookmarked(String id) => state.any((item) => item.id == id);

  Future<bool> toggle(BookmarkItem item) async {
    final exists = isBookmarked(item.id);
    final next = exists
        ? state.where((e) => e.id != item.id).toList()
        : [item, ...state];
    state = next;
    await _persist(next);
    return !exists;
  }

  Future<void> restore(BookmarkItem item) async {
    if (isBookmarked(item.id)) return;
    final next = [item, ...state];
    state = next;
    await _persist(next);
  }

  Future<void> remove(String id) async {
    final next = state.where((e) => e.id != id).toList();
    state = next;
    await _persist(next);
  }

  Future<void> clearAll() async {
    state = const [];
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_kBookmarksKey);
  }
}
