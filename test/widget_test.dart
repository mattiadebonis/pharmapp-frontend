import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pharmapp_frontend/main.dart';
import 'package:pharmapp_frontend/screens/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('App starts and shows onboarding on first launch',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Simulate first launch — onboarding not yet completed.
          onboardingCompleteProvider.overrideWith((ref) => false),
        ],
        child: const PharmaReminderApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Onboarding screen should be visible.
    expect(find.text('Pharma Reminder'), findsWidgets);
    expect(find.text('Iniziamo'), findsOneWidget);
  });

  testWidgets('App shows main navigation when onboarding is done',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Simulate returning user — onboarding already completed.
          onboardingCompleteProvider.overrideWith((ref) => true),
        ],
        child: const PharmaReminderApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Bottom navigation should be visible.
    expect(find.text('Oggi'), findsWidgets);
    expect(find.text('Armadietto'), findsWidgets);
    expect(find.text('Profilo'), findsWidgets);
  });
}
