import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/app_theme.dart';

/// Tracks whether onboarding has been completed.
/// Set to true when user exits onboarding via any path.
final onboardingCompleteProvider = StateProvider<bool>((ref) => false);

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _nextPage() {
    _goToPage(_currentPage + 1);
  }

  void _completeOnboarding() {
    ref.read(onboardingCompleteProvider.notifier).state = true;
    SharedPreferences.getInstance().then(
      (prefs) => prefs.setBool('onboarding_complete', true),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          children: [
            _WelcomeStep(onNext: _nextPage),
            _NotificationsStep(
              onEnable: _nextPage,
              onSkip: _nextPage,
            ),
            _AddMedicationStep(
              onSearch: () {
                _completeOnboarding();
                context.push('/search');
              },
              onManual: () {
                _completeOnboarding();
                context.push('/setup');
              },
              onSkip: () {
                _completeOnboarding();
                context.go('/today');
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: _StepIndicator(
            totalSteps: 3,
            currentStep: _currentPage,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Step 1: Welcome
// ---------------------------------------------------------------------------

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.medication_liquid,
            size: 120,
            color: AppColors.teal,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Pharma Reminder',
            style: textTheme.headlineLarge?.copyWith(
              fontFamily: 'Serif',
              color: AppColors.ink,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Non rimanere mai senza farmaci',
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.muted,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Tieni traccia delle scorte, ricevi promemoria per il '
            'rifornimento, gestisci le ricette.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xxl),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.teal,
                foregroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: const Text('Iniziamo'),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Step 2: Notifications Permission
// ---------------------------------------------------------------------------

class _NotificationsStep extends StatelessWidget {
  const _NotificationsStep({
    required this.onEnable,
    required this.onSkip,
  });

  final VoidCallback onEnable;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.notifications_active,
            size: 100,
            color: AppColors.amber,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Promemoria intelligenti',
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Ti avviseremo quando \u00e8 ora di riordinare i farmaci, '
            'mai per singole dosi (a meno che tu non lo chieda).',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          _ModeRow(
            icon: Icons.inventory_2_outlined,
            iconColor: AppColors.teal,
            label: 'Modalit\u00e0 Passiva',
            description: 'ti avvisiamo solo per le scorte',
          ),
          const SizedBox(height: AppSpacing.sm),
          _ModeRow(
            icon: Icons.alarm,
            iconColor: AppColors.amber,
            label: 'Modalit\u00e0 Attiva',
            description: 'promemoria anche per ogni dose',
          ),
          const SizedBox(height: AppSpacing.xxl),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onEnable,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.teal,
                foregroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: const Text('Attiva notifiche'),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.muted,
            ),
            child: const Text('Pi\u00f9 tardi'),
          ),
        ],
      ),
    );
  }
}

class _ModeRow extends StatelessWidget {
  const _ModeRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.description,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String description;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: textTheme.bodyMedium?.copyWith(color: AppColors.ink),
              children: [
                TextSpan(
                  text: '$label \u2014 ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(text: description),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Step 3: Add First Medication
// ---------------------------------------------------------------------------

class _AddMedicationStep extends StatelessWidget {
  const _AddMedicationStep({
    required this.onSearch,
    required this.onManual,
    required this.onSkip,
  });

  final VoidCallback onSearch;
  final VoidCallback onManual;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.add_circle_outline,
            size: 100,
            color: AppColors.teal,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Aggiungi il tuo primo farmaco',
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Inizia aggiungendo un farmaco al tuo armadietto. '
            'Puoi cercarlo nel catalogo AIFA o inserirlo manualmente.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xxl),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onSearch,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.teal,
                foregroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: const Text('Cerca un farmaco'),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onManual,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: const Text('Aggiungi manualmente'),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.muted,
            ),
            child: const Text('Salta per ora'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Step Indicator Dots
// ---------------------------------------------------------------------------

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.totalSteps,
    required this.currentStep,
  });

  final int totalSteps;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final isActive = index == currentStep;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.teal : AppColors.border,
            borderRadius: BorderRadius.circular(AppRadius.chip),
          ),
        );
      }),
    );
  }
}
