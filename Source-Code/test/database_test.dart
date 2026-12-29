import 'package:app/core/database/app_database.dart';
import 'package:app/core/database/electra_database_repository.dart';
import 'package:app/features/auth/data/auth_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late ElectraDatabaseRepository repo;
  late AuthRepository authRepo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = ElectraDatabaseRepository(db);
    authRepo = AuthRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Database v3 stores and verifies user accounts securely', () async {
    final reg = await authRepo.register(
      fullName: 'Asha Kumar',
      email: 'asha@example.com',
      password: 'Password123',
    );
    expect(reg.user.isEmailVerified, isFalse);

    final verified = await authRepo.verifyEmail(
      email: 'asha@example.com',
      code: reg.verificationCode,
    );
    expect(verified.isEmailVerified, isTrue);

    final loggedIn = await authRepo.login(
      email: 'asha@example.com',
      password: 'Password123',
    );
    expect(loggedIn.email, 'asha@example.com');
  });

  test('Database v3 manages profiles, bookmarks, content, and settings',
      () async {
    await repo.upsertProfile(
      email: 'asha@example.com',
      fullName: 'Asha Kumar',
      constituency: 'Ward 12',
      epicNumber: 'abc1234567',
      language: 'தமிழ்',
    );
    final profile = await repo.getProfile('asha@example.com');
    expect(profile, isNotNull);
    expect(profile!.epicNumber, 'ABC1234567');
    expect(profile.language, 'தமிழ்');

    await repo.upsertBookmark(
      itemId: 'bm_1',
      title: 'Why Every Vote Matters',
      subtitle: 'Turnout shapes civic policies',
      category: 'Articles',
      route: '/awareness',
    );
    expect((await repo.getAllBookmarks()).length, 1);

    await repo.upsertContent(
      itemId: 'cms_1',
      type: 'faq',
      title: 'What is Form 6?',
      body: 'Form 6 is used for new voter registration.',
      category: 'Registration',
      updatedAt: '2026-12-29',
    );
    expect((await repo.getContentByType('faq')).length, 1);

    await repo.setSetting('theme_mode', 'dark');
    expect(await repo.getSetting('theme_mode'), 'dark');

    final stats = await repo.getStats();
    expect(stats.profilesCount, 1);
    expect(stats.bookmarksCount, 1);
    expect(stats.contentCount, 1);
    expect(stats.settingsCount, 1);

    await repo.deleteBookmark('bm_1');
    await repo.deleteContent('cms_1');
    await repo.deleteSetting('theme_mode');
    expect((await repo.getAllBookmarks()), isEmpty);
    expect((await repo.getAllContent()), isEmpty);
    expect(await repo.getSetting('theme_mode'), isNull);
  });
}
