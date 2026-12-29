import 'package:app/app.dart';
import 'package:app/core/database/database_providers.dart';
import 'package:app/features/admin/presentation/admin_dashboard_screen.dart';
import 'package:app/features/admin/presentation/admin_login_screen.dart';
import 'package:app/features/awareness/presentation/awareness_screen.dart';
import 'package:app/features/bookmarks/data/bookmarks_controller.dart';
import 'package:app/features/bookmarks/presentation/bookmarks_screen.dart';
import 'package:app/features/home/data/notes_repository.dart';
import 'package:app/features/eligibility/presentation/eligibility_screen.dart';
import 'package:app/features/home/presentation/home_screen.dart';
import 'package:app/features/polling_station/presentation/polling_station_screen.dart';
import 'package:app/features/profile/presentation/profile_screen.dart';
import 'package:app/features/quiz/presentation/quiz_screen.dart';
import 'package:app/features/registration_guide/presentation/registration_guide_screen.dart';
import 'package:app/features/search/presentation/global_search_screen.dart';
import 'package:app/features/updates/presentation/updates_screen.dart';
import 'package:app/features/documents/presentation/documents_screen.dart';
import 'package:app/features/election_info/presentation/election_info_screen.dart';
import 'package:app/features/faq/presentation/faq_screen.dart';
import 'package:app/features/voter_id/presentation/voter_id_screen.dart';
import 'package:app/features/voting_process/presentation/voting_process_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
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

    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Electra'), findsOneWidget);
    expect(find.text('Your Vote, Your Voice'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    expect(find.text('Voter Awareness'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Electra'), findsOneWidget);
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
    expect(find.text('Join Electra'), findsOneWidget);
  });

  testWidgets('Home dashboard renders cards and 4-tab navigation works',
      (WidgetTester tester) async {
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

    expect(find.text('QUICK ACCESS'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Eligibility'), findsOneWidget);
    expect(find.text('VOTER SERVICES'), findsOneWidget);
    expect(find.text('IMPORTANT UPDATES'), findsOneWidget);
    expect(find.text('No reminders saved'), findsOneWidget);
  });

  testWidgets('Profile screen renders editable info, preferences, and settings',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'profile_full_name': 'Asha Kumar',
      'profile_constituency': 'Ward 12',
    });
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/profile',
      routes: [
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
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

    expect(find.text('Asha Kumar'), findsWidgets);
    expect(find.text('PERSONAL INFORMATION'), findsOneWidget);
    expect(find.text('PREFERENCES'), findsOneWidget);
    expect(find.text('ACCOUNT SETTINGS'), findsOneWidget);
    expect(find.text('Save Changes'), findsOneWidget);
  });

  testWidgets('Eligibility screen updates interactive checklist count',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/eligibility',
      routes: [
        GoRoute(
          path: '/eligibility',
          builder: (context, state) => const EligibilityScreen(),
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

    expect(find.text('0 of 6 Requirements Met'), findsOneWidget);
    expect(find.text('Age (18+)'), findsOneWidget);
    expect(find.text('Citizenship'), findsOneWidget);

    await tester.tap(find.text('I am 18 years old or older'));
    await tester.pumpAndSettle();

    expect(find.text('1 of 6 Requirements Met'), findsOneWidget);
  });

  testWidgets('Registration guide shows steps, documents, and official links',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/registration-guide',
      routes: [
        GoRoute(
          path: '/registration-guide',
          builder: (context, state) => const RegistrationGuideScreen(),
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

    expect(find.text('0 of 5 Steps Completed'), findsOneWidget);
    expect(find.text('Confirm Eligibility'), findsOneWidget);
    expect(find.text('REQUIRED DETAILS & DOCUMENTS'), findsOneWidget);
    expect(find.text('https://voters.eci.gov.in'), findsOneWidget);

    await tester.tap(find.text('Confirm Eligibility'));
    await tester.pumpAndSettle();

    expect(find.text('1 of 5 Steps Completed'), findsOneWidget);
  });

  testWidgets('Voter ID screen displays EPIC card, corrections, and links',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'voter_id_epic_number': 'ABC1234567',
      'profile_full_name': 'Asha Kumar',
    });
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/voter-id',
      routes: [
        GoRoute(
          path: '/voter-id',
          builder: (context, state) => const VoterIdScreen(),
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

    expect(find.text('ABC1234567'), findsOneWidget);
    expect(find.text('APPLICATION GUIDANCE'), findsOneWidget);
    expect(find.text('CORRECTION PROCEDURES'), findsOneWidget);
    expect(find.text('https://voters.eci.gov.in/home/track'), findsOneWidget);
  });

  testWidgets('Documents screen organizes proofs and toggles checklist items',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/documents',
      routes: [
        GoRoute(
          path: '/documents',
          builder: (context, state) => const DocumentsScreen(),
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

    expect(find.text('0 of 15 Documents Ready'), findsOneWidget);
    expect(find.text('IDENTITY PROOF'), findsOneWidget);
    expect(find.text('Export / Download Checklist'), findsOneWidget);

    await tester.tap(find.text('Aadhaar Card').first);
    await tester.pumpAndSettle();

    expect(find.text('1 of 15 Documents Ready'), findsOneWidget);
  });

  testWidgets('Election info screen renders all civic sections',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/election-info',
      routes: [
        GoRoute(
          path: '/election-info',
          builder: (context, state) => const ElectionInfoScreen(),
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

    expect(find.text('Understanding Elections'), findsOneWidget);
    expect(find.text('ELECTION TYPES'), findsOneWidget);
    expect(find.text('DEMOCRATIC SYSTEMS'), findsOneWidget);
    expect(find.text('VOTER RESPONSIBILITIES'), findsOneWidget);
    expect(find.text('IMPORTANT ELECTION GUIDELINES'), findsOneWidget);
  });

  testWidgets('Voting process screen renders steps and polling day instructions',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/voting-process',
      routes: [
        GoRoute(
          path: '/voting-process',
          builder: (context, state) => const VotingProcessScreen(),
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

    expect(find.text('Your Polling Day Guide'), findsOneWidget);
    expect(find.text('STEP-BY-STEP VOTING FLOW'), findsOneWidget);
    expect(find.text('Reach Your Polling Station'), findsOneWidget);
    expect(find.text('POLLING DAY INSTRUCTIONS'), findsOneWidget);
    expect(find.text("Do's"), findsOneWidget);
    expect(find.text("Don'ts"), findsOneWidget);
  });

  testWidgets('Polling station screen searches booths and shows official links',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/polling-station',
      routes: [
        GoRoute(
          path: '/polling-station',
          builder: (context, state) => const PollingStationScreen(),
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

    expect(find.text('Find Your Polling Booth'), findsOneWidget);
    expect(find.text('PS-101-A'), findsOneWidget);
    expect(find.text('OFFICIAL SEARCH SERVICES'), findsOneWidget);
    expect(find.text('https://electoralsearch.eci.gov.in'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Ward 19');
    await tester.pumpAndSettle();

    expect(find.text('PS-309-C'), findsOneWidget);
    expect(find.text('PS-101-A'), findsNothing);
  });

  testWidgets('Notifications screen filters categories and marks all read',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/updates',
      routes: [
        GoRoute(
          path: '/updates',
          builder: (context, state) => const UpdatesScreen(),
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

    expect(find.text('5 Unread Notifications'), findsOneWidget);
    expect(find.text('Announcements'), findsWidgets);
    expect(find.text('Reminders'), findsWidgets);

    await tester.tap(find.text('Mark Read'));
    await tester.pumpAndSettle();

    expect(find.text('All Caught Up!'), findsOneWidget);
  });

  testWidgets('Global search filters across categories and keywords',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/search',
      routes: [
        GoRoute(
          path: '/search',
          builder: (context, state) => const GlobalSearchScreen(),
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

    expect(find.text('Search Electra'), findsOneWidget);
    expect(find.text('15 RESULTS'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Form 6');
    await tester.pumpAndSettle();

    expect(find.text('1 RESULT'), findsOneWidget);
    expect(find.text('New Voter Registration (Form 6)'), findsOneWidget);
  });

  testWidgets('Language switcher toggles Home dashboard between English and Tamil',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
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

    expect(find.text('Electra'), findsOneWidget);
    expect(find.text('QUICK ACCESS'), findsOneWidget);

    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(find.text('எலக்ட்ரா'), findsOneWidget);
    expect(find.text('விரைவு அணுகல்'), findsOneWidget);
  });

  testWidgets('FAQ screen searches questions and expands answers',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/faq',
      routes: [
        GoRoute(
          path: '/faq',
          builder: (context, state) => const FaqScreen(),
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

    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    expect(find.text('12 QUESTIONS'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'e-EPIC');
    await tester.pumpAndSettle();

    expect(find.text('What is an e-EPIC?'), findsOneWidget);
    await tester.tap(find.text('What is an e-EPIC?'));
    await tester.pumpAndSettle();

    expect(find.textContaining('digital PDF version'), findsOneWidget);
  });

  testWidgets('Awareness screen filters resources and opens article reader',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/awareness',
      routes: [
        GoRoute(
          path: '/awareness',
          builder: (context, state) => const AwarenessScreen(),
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

    expect(find.text('Learn. Participate. Lead.'), findsOneWidget);
    expect(find.text('6 EDUCATIONAL RESOURCES'), findsOneWidget);

    await tester.tap(find.text('Why Every Single Vote Matters'));
    await tester.pumpAndSettle();

    expect(find.text('KEY TAKEAWAYS'), findsOneWidget);
  });

  testWidgets('Quiz screen plays Easy level, shows explanation, and tracks score',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/quiz',
      routes: [
        GoRoute(
          path: '/quiz',
          builder: (context, state) => const QuizScreen(),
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

    expect(find.text('0% Learning Mastery'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);

    await tester.tap(find.text('Easy'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 3'), findsOneWidget);
    await tester.tap(find.text('18 years'));
    await tester.pumpAndSettle();

    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
  });

  testWidgets('Bookmarks screen saves, displays, and removes items',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/bookmarks',
      routes: [
        GoRoute(
          path: '/bookmarks',
          builder: (context, state) => const BookmarksScreen(),
        ),
      ],
    );

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bookmarksControllerProvider.notifier).toggle(
          const BookmarkItem(
            id: 'b1',
            title: 'Why Every Single Vote Matters',
            subtitle: 'How turnout shapes civic policies.',
            category: 'Articles',
            route: '/awareness',
          ),
        );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 Saved Item'), findsOneWidget);
    expect(find.text('Why Every Single Vote Matters'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.text('No bookmarks saved yet'), findsOneWidget);
  });

  testWidgets('Admin login sets up credentials and opens content dashboard',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final router = GoRouter(
      initialLocation: '/admin/login',
      routes: [
        GoRoute(
          path: '/admin/login',
          builder: (context, state) => const AdminLoginScreen(),
        ),
        GoRoute(
          path: '/admin',
          builder: (context, state) => const AdminDashboardScreen(),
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

    expect(find.text('Set Up Admin Access'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'admin@electra.org');
    await tester.enterText(fields.at(1), 'Secure123');
    await tester.enterText(fields.at(2), 'Secure123');

    await tester.ensureVisible(find.text('Create Admin & Continue'));
    await tester.tap(find.text('Create Admin & Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Admin Dashboard'), findsOneWidget);
    expect(find.text('4 Managed Entries'), findsOneWidget);
    expect(find.text('How do I check my name in the voter list?'), findsOneWidget);
  });
}
