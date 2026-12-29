import 'package:app/core/database/app_database.dart';
import 'package:app/core/database/database_providers.dart';
import 'package:app/features/admin/data/admin_controller.dart';
import 'package:app/features/auth/data/auth_repository.dart';
import 'package:app/features/auth/presentation/login_screen.dart';
import 'package:app/features/home/data/notes_repository.dart';
import 'package:app/features/home/presentation/home_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Authentication Security', () {
    late AppDatabase db;
    late AuthRepository authRepo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      authRepo = AuthRepository(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('rejects weak password, invalid email, and duplicate accounts', () async {
      await expectLater(
        () => authRepo.register(
          fullName: 'A',
          email: 'asha@example.com',
          password: 'Password123',
        ),
        throwsA(isA<AuthException>()),
      );

      await expectLater(
        () => authRepo.register(
          fullName: 'Asha Kumar',
          email: 'invalid-email',
          password: 'Password123',
        ),
        throwsA(isA<AuthException>()),
      );

      await expectLater(
        () => authRepo.register(
          fullName: 'Asha Kumar',
          email: 'asha@example.com',
          password: '123',
        ),
        throwsA(isA<AuthException>()),
      );

      await authRepo.register(
        fullName: 'Asha Kumar',
        email: 'asha@example.com',
        password: 'Password123',
      );

      // Duplicate (case-insensitive) must be rejected
      await expectLater(
        () => authRepo.register(
          fullName: 'Asha Duplicate',
          email: 'ASHA@EXAMPLE.COM',
          password: 'OtherPassword123',
        ),
        throwsA(isA<AuthException>()),
      );
    });

    test('rejects wrong password and invalid verification/reset codes', () async {
      final reg = await authRepo.register(
        fullName: 'Ravi Verma',
        email: 'ravi@example.com',
        password: 'CorrectPassword1',
      );

      await expectLater(
        () => authRepo.login(
          email: 'ravi@example.com',
          password: 'WrongPassword1',
        ),
        throwsA(isA<AuthException>()),
      );

      await expectLater(
        () => authRepo.verifyEmail(
          email: 'ravi@example.com',
          code: '000000',
        ),
        throwsA(isA<AuthException>()),
      );

      final verified = await authRepo.verifyEmail(
        email: 'ravi@example.com',
        code: reg.verificationCode,
      );
      expect(verified.isEmailVerified, isTrue);

      final resetCode = await authRepo.requestPasswordReset('ravi@example.com');
      await expectLater(
        () => authRepo.resetPassword(
          email: 'ravi@example.com',
          code: '111111',
          newPassword: 'NewPassword2',
        ),
        throwsA(isA<AuthException>()),
      );

      await authRepo.resetPassword(
        email: 'ravi@example.com',
        code: resetCode,
        newPassword: 'NewPassword2',
      );

      // Old password no longer works
      await expectLater(
        () => authRepo.login(
          email: 'ravi@example.com',
          password: 'CorrectPassword1',
        ),
        throwsA(isA<AuthException>()),
      );

      // New password succeeds
      final user = await authRepo.login(
        email: 'ravi@example.com',
        password: 'NewPassword2',
      );
      expect(user.email, 'ravi@example.com');
    });
  });

  group('Admin Auth Security', () {
    test('rejects wrong admin password and clears session on logout', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(adminControllerProvider.notifier);
      final setupOk = await notifier.setupAdmin(
        email: 'admin@electra.org',
        password: 'StrongPassword9',
      );
      expect(setupOk, isTrue);
      expect(container.read(adminControllerProvider).isAuthenticated, isTrue);

      await notifier.logout();
      expect(container.read(adminControllerProvider).isAuthenticated, isFalse);

      final badLogin = await notifier.login(
        email: 'admin@electra.org',
        password: 'WrongPassword',
      );
      expect(badLogin, isFalse);
      expect(container.read(adminControllerProvider).isAuthenticated, isFalse);

      final goodLogin = await notifier.login(
        email: 'admin@electra.org',
        password: 'StrongPassword9',
      );
      expect(goodLogin, isTrue);
      expect(container.read(adminControllerProvider).isAuthenticated, isTrue);
    });
  });

  group('Accessibility & Narrow Viewport Resilience', () {
    testWidgets('Home dashboard renders cleanly on 360px mobile with tooltips',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      SharedPreferences.setMockInitialValues({'onboarding_completed': true});
      final prefs = await SharedPreferences.getInstance();

      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            notesStreamProvider.overrideWith((ref) => Stream.value([])),
          ],
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byTooltip('Search'), findsOneWidget);
      expect(find.byTooltip('Important Updates'), findsOneWidget);
      expect(find.byTooltip('Profile'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Login screen renders cleanly on 360px mobile viewport',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final router = GoRouter(
        initialLocation: '/login',
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
          ],
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Electra'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
