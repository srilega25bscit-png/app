import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'database_providers.dart';

class DatabaseStats {
  const DatabaseStats({
    required this.usersCount,
    required this.profilesCount,
    required this.bookmarksCount,
    required this.contentCount,
    required this.remindersCount,
    required this.settingsCount,
  });

  final int usersCount;
  final int profilesCount;
  final int bookmarksCount;
  final int contentCount;
  final int remindersCount;
  final int settingsCount;

  int get totalRecords =>
      usersCount +
      profilesCount +
      bookmarksCount +
      contentCount +
      remindersCount +
      settingsCount;
}

final electraDatabaseRepositoryProvider =
    Provider<ElectraDatabaseRepository>((ref) {
  return ElectraDatabaseRepository(ref.watch(appDatabaseProvider));
});

/// Unified offline-first SQLite repository managing profiles, bookmarks,
/// CMS content, and application settings safely through Drift queries.
class ElectraDatabaseRepository {
  ElectraDatabaseRepository(this._db);

  final AppDatabase _db;

  // --- User Profiles ---

  Future<UserProfile?> getProfile(String email) {
    final normalized = email.trim().toLowerCase();
    return (_db.select(_db.userProfiles)
          ..where((p) => p.email.equals(normalized)))
        .getSingleOrNull();
  }

  Future<void> upsertProfile({
    required String email,
    required String fullName,
    String phone = '',
    String dateOfBirth = '',
    String constituency = '',
    String address = '',
    String epicNumber = '',
    int avatarColorIndex = 0,
    int avatarIconIndex = 0,
    bool pollingReminders = true,
    bool electionUpdatesAlerts = true,
    String language = 'English',
  }) async {
    final normalized = email.trim().toLowerCase();
    await _db.into(_db.userProfiles).insertOnConflictUpdate(
          UserProfilesCompanion.insert(
            email: normalized,
            fullName: Value(fullName.trim()),
            phone: Value(phone.trim()),
            dateOfBirth: Value(dateOfBirth.trim()),
            constituency: Value(constituency.trim()),
            address: Value(address.trim()),
            epicNumber: Value(epicNumber.trim().toUpperCase()),
            avatarColorIndex: Value(avatarColorIndex),
            avatarIconIndex: Value(avatarIconIndex),
            pollingReminders: Value(pollingReminders),
            electionUpdatesAlerts: Value(electionUpdatesAlerts),
            language: Value(language),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  // --- Bookmarks ---

  Future<List<SavedBookmark>> getAllBookmarks() {
    return (_db.select(_db.savedBookmarks)
          ..orderBy([(b) => OrderingTerm.desc(b.createdAt)]))
        .get();
  }

  Future<void> upsertBookmark({
    required String itemId,
    required String title,
    required String subtitle,
    required String category,
    required String route,
  }) async {
    await _db.into(_db.savedBookmarks).insertOnConflictUpdate(
          SavedBookmarksCompanion.insert(
            itemId: itemId,
            title: title,
            subtitle: Value(subtitle),
            category: Value(category),
            route: Value(route),
          ),
        );
  }

  Future<int> deleteBookmark(String itemId) {
    return (_db.delete(_db.savedBookmarks)
          ..where((b) => b.itemId.equals(itemId)))
        .go();
  }

  Future<int> clearAllBookmarks() {
    return _db.delete(_db.savedBookmarks).go();
  }

  // --- Managed CMS Content ---

  Future<List<ManagedContentData>> getContentByType(String type) {
    return (_db.select(_db.managedContent)
          ..where((c) => c.type.equals(type)))
        .get();
  }

  Future<List<ManagedContentData>> getAllContent() {
    return _db.select(_db.managedContent).get();
  }

  Future<void> upsertContent({
    required String itemId,
    required String type,
    required String title,
    required String body,
    required String category,
    required String updatedAt,
  }) async {
    await _db.into(_db.managedContent).insertOnConflictUpdate(
          ManagedContentCompanion.insert(
            itemId: itemId,
            type: type,
            title: title.trim(),
            body: body.trim(),
            category: Value(category.trim().isEmpty ? 'General' : category.trim()),
            updatedAt: updatedAt,
          ),
        );
  }

  Future<int> deleteContent(String itemId) {
    return (_db.delete(_db.managedContent)
          ..where((c) => c.itemId.equals(itemId)))
        .go();
  }

  // --- Application Key-Value Settings ---

  Future<String?> getSetting(String key) async {
    final row = await (_db.select(_db.appSettingsStore)
          ..where((s) => s.settingKey.equals(key)))
        .getSingleOrNull();
    return row?.settingValue;
  }

  Future<void> setSetting(String key, String value) async {
    await _db.into(_db.appSettingsStore).insertOnConflictUpdate(
          AppSettingsStoreCompanion.insert(
            settingKey: key,
            settingValue: value,
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<int> deleteSetting(String key) {
    return (_db.delete(_db.appSettingsStore)
          ..where((s) => s.settingKey.equals(key)))
        .go();
  }

  // --- Diagnostics / Summary ---

  Future<DatabaseStats> getStats() async {
    final users = await _db.select(_db.appUsers).get();
    final profiles = await _db.select(_db.userProfiles).get();
    final bookmarks = await _db.select(_db.savedBookmarks).get();
    final content = await _db.select(_db.managedContent).get();
    final reminders = await _db.select(_db.appNotes).get();
    final settings = await _db.select(_db.appSettingsStore).get();

    return DatabaseStats(
      usersCount: users.length,
      profilesCount: profiles.length,
      bookmarksCount: bookmarks.length,
      contentCount: content.length,
      remindersCount: reminders.length,
      settingsCount: settings.length,
    );
  }
}
