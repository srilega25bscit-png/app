import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Starter offline-first table to validate the local Drift/SQLite backend.
class AppNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  TextColumn get content => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Offline-first user account table with salted password hashes.
class AppUsers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text().withLength(min: 2, max: 100)();
  TextColumn get email => text().unique()();
  TextColumn get passwordHash => text()();
  TextColumn get salt => text()();
  BoolColumn get isEmailVerified =>
      boolean().withDefault(const Constant(false))();
  TextColumn get verificationCode => text().nullable()();
  TextColumn get resetCode => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Persisted voter profile details linked to the account email.
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get email => text().unique()();
  TextColumn get fullName => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get dateOfBirth => text().withDefault(const Constant(''))();
  TextColumn get constituency => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get epicNumber => text().withDefault(const Constant(''))();
  IntColumn get avatarColorIndex => integer().withDefault(const Constant(0))();
  IntColumn get avatarIconIndex => integer().withDefault(const Constant(0))();
  BoolColumn get pollingReminders =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get electionUpdatesAlerts =>
      boolean().withDefault(const Constant(true))();
  TextColumn get language => text().withDefault(const Constant('English'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Saved voter awareness bookmarks table.
class SavedBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get itemId => text().unique()();
  TextColumn get title => text()();
  TextColumn get subtitle => text().withDefault(const Constant(''))();
  TextColumn get category => text().withDefault(const Constant('Awareness'))();
  TextColumn get route => text().withDefault(const Constant('/awareness'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Managed CMS content (FAQs, articles, announcements, voter info).
class ManagedContent extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get itemId => text().unique()();
  TextColumn get type => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get category => text().withDefault(const Constant('General'))();
  TextColumn get updatedAt => text()();
}

/// Centralized key-value store for application preferences & checklist state.
class AppSettingsStore extends Table {
  TextColumn get settingKey => text()();
  TextColumn get settingValue => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {settingKey};
}

@DriftDatabase(
  tables: [
    AppNotes,
    AppUsers,
    UserProfiles,
    SavedBookmarks,
    ManagedContent,
    AppSettingsStore,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(appUsers);
          }
          if (from < 3) {
            await m.createTable(userProfiles);
            await m.createTable(savedBookmarks);
            await m.createTable(managedContent);
            await m.createTable(appSettingsStore);
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'app_db');
  }
}
