import 'package:app/app.dart';
import 'package:app/core/database/database_providers.dart';
import 'package:app/features/home/data/notes_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
      'First-time flow: Splash -> Onboarding (4 slides) -> Login -> Register',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          notesStreamProvider.overrideWith((ref) => Stream.value([])),
        ],
        child: const App(),
      ),
    );

    // Splash screen
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Electra'), findsOneWidget);
    expect(find.text('Your Vote, Your Voice'), findsOneWidget);

    // Transitions to Onboarding
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    expect(find.text('Voter Awareness'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Simple Registration'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Check Eligibility'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Electra Benefits'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Login screen
    expect(find.text('Welcome to Electra'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);

    // Navigate to Register screen
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Join Electra'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });
}
