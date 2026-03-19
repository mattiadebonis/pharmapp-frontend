import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../screens/today/today_view.dart';
import '../screens/cabinet/cabinet_view.dart';
import '../screens/profile/profile_view.dart';
import '../screens/search/medication_search_screen.dart';
import '../screens/setup/medication_setup_screen.dart';
import '../screens/detail/medication_detail_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/caregiver/caregiver_screen.dart';
import '../screens/export/export_config_screen.dart';
import '../screens/paywall/paywall_screen.dart';
import '../core/subscription/subscription_service.dart';

// ---------------------------------------------------------------------------
// Router
// ---------------------------------------------------------------------------

/// Creates the app router with onboarding redirect.
///
/// Pass a [WidgetRef] so the router can check whether onboarding has been
/// completed.  When [onboardingCompleteProvider] is `false` *and* the user
/// is trying to reach a non-onboarding route, they are redirected to
/// `/onboarding`.
GoRouter createRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/today',
    redirect: (context, state) {
      final onboardingDone = ref.read(onboardingCompleteProvider);
      final isOnboardingRoute =
          state.matchedLocation.startsWith('/onboarding');

      // Not yet onboarded → send to onboarding
      if (!onboardingDone && !isOnboardingRoute) {
        return '/onboarding';
      }

      // Already onboarded but hitting /onboarding → send to today
      if (onboardingDone && isOnboardingRoute) {
        return '/today';
      }

      return null; // no redirect
    },
    routes: [
      // ----- Onboarding -----
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // ----- Tabbed shell (bottom navigation) -----
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/today',
                builder: (context, state) => const TodayView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cabinet',
                builder: (context, state) => const CabinetView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileView(),
              ),
            ],
          ),
        ],
      ),

      // ----- Modal / push routes -----
      GoRoute(
        path: '/search',
        builder: (context, state) => const MedicationSearchScreen(),
      ),
      GoRoute(
        path: '/setup',
        builder: (context, state) => const MedicationSetupScreen(),
      ),
      GoRoute(
        path: '/medication/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return MedicationDetailScreen(medicationId: id);
        },
      ),
      GoRoute(
        path: '/caregiver',
        builder: (context, state) => const CaregiverScreen(),
      ),
      GoRoute(
        path: '/export',
        builder: (context, state) => const ExportConfigScreen(),
      ),
      GoRoute(
        path: '/paywall',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>?;
          return PaywallScreen(
            variant: args?['variant'] as PaywallVariant? ?? PaywallVariant.light,
            highlightFeature: args?['feature'] as Feature?,
          );
        },
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Shell scaffold with bottom NavigationBar
// ---------------------------------------------------------------------------

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today),
            label: 'Oggi',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication),
            label: 'Armadietto',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profilo',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Temporary placeholder screen (for routes not yet implemented)
// ---------------------------------------------------------------------------

class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
