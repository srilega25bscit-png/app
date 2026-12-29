import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../features/admin/presentation/admin_login_screen.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/awareness/presentation/awareness_screen.dart';
import '../../features/bookmarks/presentation/bookmarks_screen.dart';
import '../../features/documents/presentation/documents_screen.dart';
import '../../features/election_info/presentation/election_info_screen.dart';
import '../../features/eligibility/presentation/eligibility_screen.dart';
import '../../features/faq/presentation/faq_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/polling_station/presentation/polling_station_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/quiz/presentation/quiz_screen.dart';
import '../../features/registration_guide/presentation/registration_guide_screen.dart';
import '../../features/search/presentation/global_search_screen.dart';
import '../../features/services/presentation/services_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/updates/presentation/updates_screen.dart';
import '../../features/voter_id/presentation/voter_id_screen.dart';
import '../../features/voting_process/presentation/voting_process_screen.dart';
import '../localization/app_localizations.dart';
import '../widgets/responsive_layout.dart';

CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: const Duration(milliseconds: 350),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => _fadePage(state, const SplashScreen()),
      ),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) =>
            _fadePage(state, const OnboardingScreen()),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _fadePage(state, const LoginScreen()),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) =>
            _fadePage(state, const RegisterScreen()),
      ),
      GoRoute(
        path: '/verify-email',
        pageBuilder: (context, state) =>
            _fadePage(state, const VerifyEmailScreen()),
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) =>
            _fadePage(state, const ForgotPasswordScreen()),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) =>
            _fadePage(state, const ProfileScreen()),
      ),
      GoRoute(
        path: '/eligibility',
        pageBuilder: (context, state) =>
            _fadePage(state, const EligibilityScreen()),
      ),
      GoRoute(
        path: '/registration-guide',
        pageBuilder: (context, state) =>
            _fadePage(state, const RegistrationGuideScreen()),
      ),
      GoRoute(
        path: '/voter-id',
        pageBuilder: (context, state) =>
            _fadePage(state, const VoterIdScreen()),
      ),
      GoRoute(
        path: '/documents',
        pageBuilder: (context, state) =>
            _fadePage(state, const DocumentsScreen()),
      ),
      GoRoute(
        path: '/election-info',
        pageBuilder: (context, state) =>
            _fadePage(state, const ElectionInfoScreen()),
      ),
      GoRoute(
        path: '/voting-process',
        pageBuilder: (context, state) =>
            _fadePage(state, const VotingProcessScreen()),
      ),
      GoRoute(
        path: '/polling-station',
        pageBuilder: (context, state) =>
            _fadePage(state, const PollingStationScreen()),
      ),
      GoRoute(
        path: '/search',
        pageBuilder: (context, state) =>
            _fadePage(state, const GlobalSearchScreen()),
      ),
      GoRoute(
        path: '/faq',
        pageBuilder: (context, state) => _fadePage(state, const FaqScreen()),
      ),
      GoRoute(
        path: '/awareness',
        pageBuilder: (context, state) =>
            _fadePage(state, const AwarenessScreen()),
      ),
      GoRoute(
        path: '/quiz',
        pageBuilder: (context, state) => _fadePage(state, const QuizScreen()),
      ),
      GoRoute(
        path: '/bookmarks',
        pageBuilder: (context, state) =>
            _fadePage(state, const BookmarksScreen()),
      ),
      GoRoute(
        path: '/admin/login',
        pageBuilder: (context, state) =>
            _fadePage(state, const AdminLoginScreen()),
      ),
      GoRoute(
        path: '/admin',
        pageBuilder: (context, state) =>
            _fadePage(state, const AdminDashboardScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                pageBuilder: (context, state) =>
                    _fadePage(state, const HomeScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/services',
                builder: (context, state) => const ServicesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/updates',
                builder: (context, state) => const UpdatesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class _AppShell extends ConsumerWidget {
  const _AppShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appStringsProvider);
    final isWide = ResponsiveLayout.isWide(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              extended: isDesktop,
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Icon(
                  Icons.how_to_vote_rounded,
                  size: 28,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              destinations: [
                NavigationRailDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home_rounded),
                  label: Text(s.navHome),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.grid_view_outlined),
                  selectedIcon: const Icon(Icons.grid_view_rounded),
                  label: Text(s.navServices),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.notifications_outlined),
                  selectedIcon: const Icon(Icons.notifications_rounded),
                  label: Text(s.navUpdates),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.settings_outlined),
                  selectedIcon: const Icon(Icons.settings_rounded),
                  label: Text(s.navSettings),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onSelect,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view_rounded),
            label: s.navServices,
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_outlined),
            selectedIcon: const Icon(Icons.notifications_rounded),
            label: s.navUpdates,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded),
            label: s.navSettings,
          ),
        ],
      ),
    );
  }
}
