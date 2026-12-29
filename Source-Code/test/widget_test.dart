import 'package:app/app.dart';
import 'package:app/core/database/database_providers.dart';
import 'package:app/features/home/data/notes_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('First-time flow: Splash -> Onboarding (4 slides) -> Home -> Settings',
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

    // Home screen
    expect(find.text('Project Setup Ready'), findsOneWidget);
    expect(find.text('No records yet'), findsOneWidget);

    // Navigate to Settings
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('APPEARANCE'), findsOneWidget);
    expect(find.text('Replay Onboarding Tour'), findsOneWidget);
  });
}
