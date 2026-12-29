import 'package:app/app.dart';
import 'package:app/core/database/database_providers.dart';
import 'package:app/features/home/data/notes_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
      'Splash screen animates Electra branding then navigates to Home and Settings',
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

    // Initial splash frame renders Electra branding & tagline
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Electra'), findsOneWidget);
    expect(find.text('Your Vote, Your Voice'), findsOneWidget);

    // Advance past splash timer and settle smooth transition into Home
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    expect(find.text('Project Setup Ready'), findsOneWidget);
    expect(find.text('No records yet'), findsOneWidget);

    // Navigate to Settings
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('APPEARANCE'), findsOneWidget);
    expect(find.text('Theme Mode'), findsOneWidget);
  });
}
