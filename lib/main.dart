import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'router/app_router.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Check persisted onboarding state before building the widget tree.
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool('onboarding_complete') ?? false;

  runApp(
    ProviderScope(
      overrides: [
        // Seed the provider with the persisted value.
        onboardingCompleteProvider.overrideWith((ref) => onboardingDone),
      ],
      child: const PharmaReminderApp(),
    ),
  );
}

class PharmaReminderApp extends ConsumerWidget {
  const PharmaReminderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Re-read so that when the user completes onboarding the router updates.
    ref.watch(onboardingCompleteProvider);

    final router = createRouter(ref);

    return MaterialApp.router(
      title: 'Pharma Reminder',
      theme: AppTheme.light,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
