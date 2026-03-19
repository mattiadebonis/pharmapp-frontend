import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/subscription/subscription_service.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Paywall variant
// ---------------------------------------------------------------------------

/// Visual variant of the paywall screen.
enum PaywallVariant {
  /// Light cream background -- launched from Profile settings.
  light,

  /// Dark ink background -- launched when hitting a feature gate.
  dark,

  /// Cream background with a contextual feature highlight banner.
  contextual,
}

// ---------------------------------------------------------------------------
// Paywall screen
// ---------------------------------------------------------------------------

class PaywallScreen extends ConsumerWidget {
  final PaywallVariant variant;
  final Feature? highlightFeature;

  const PaywallScreen({
    super.key,
    this.variant = PaywallVariant.light,
    this.highlightFeature,
  });

  // -- palette helpers -------------------------------------------------------

  bool get _isDark => variant == PaywallVariant.dark;

  Color get _bg => _isDark ? AppColors.ink : AppColors.cream;
  Color get _textPrimary => _isDark ? AppColors.cream : AppColors.ink;
  Color get _textSecondary =>
      _isDark ? AppColors.cream.withValues(alpha: 0.7) : AppColors.muted;
  Color get _cardBg =>
      _isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.surface;
  Color get _cardBorder =>
      _isDark ? Colors.white.withValues(alpha: 0.12) : AppColors.border;
  Color get _rowAlt =>
      _isDark ? Colors.white.withValues(alpha: 0.04) : AppColors.cream;
  Color get _checkColor => AppColors.teal;
  Color get _crossColor =>
      _isDark ? Colors.white.withValues(alpha: 0.25) : AppColors.muted;

  // -- feature comparison data ------------------------------------------------

  // Per feature: [free, pro, family]
  static const List<_FeatureRow> _featureRows = [
    _FeatureRow('Farmaci illimitati', free: true, pro: true, family: true),
    _FeatureRow('Storico completo', free: false, pro: true, family: true),
    _FeatureRow('Export PDF', free: false, pro: true, family: true),
    _FeatureRow('Widget iOS/Android', free: false, pro: true, family: true),
    _FeatureRow('Notifiche caregiver', free: false, pro: true, family: true),
    _FeatureRow('Condivisione famiglia', free: false, pro: false, family: true),
    _FeatureRow('Supporto prioritario', free: false, pro: false, family: true),
  ];

  // -- contextual banner label -----------------------------------------------

  String? get _contextualBannerText {
    if (variant != PaywallVariant.contextual || highlightFeature == null) {
      return null;
    }
    switch (highlightFeature!) {
      case Feature.exportPdf:
        return 'L\'export PDF richiede Pharma Reminder Pro';
      case Feature.travelMode:
        return 'La modalita viaggio richiede Pharma Reminder Pro';
      case Feature.nativeWidgets:
        return 'I widget richiedono Pharma Reminder Pro';
      case Feature.caregiverPush:
        return 'Le notifiche caregiver richiedono Pharma Reminder Pro';
      case Feature.familySharing:
        return 'La condivisione famiglia richiede il piano Famiglia';
      case Feature.prioritySupport:
        return 'Il supporto prioritario richiede il piano Famiglia';
      case Feature.fullHistory:
        return 'Lo storico completo richiede Pharma Reminder Pro';
      case Feature.unlimitedProfiles:
        return 'I profili illimitati richiedono Pharma Reminder Pro';
      default:
        return 'Questa funzione richiede Pharma Reminder Pro';
    }
  }

  // -- build -----------------------------------------------------------------

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            // Close button
            _buildCloseRow(context),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                ),
                child: Column(
                  children: [
                    // Contextual banner
                    if (_contextualBannerText != null) ...[
                      _buildContextualBanner(theme),
                      const SizedBox(height: AppSpacing.lg),
                    ],

                    // Header
                    _buildHeader(theme),
                    const SizedBox(height: AppSpacing.xxl),

                    // Feature comparison card
                    _buildFeatureComparison(theme),
                    const SizedBox(height: AppSpacing.xxl),

                    // Pricing cards
                    _buildPricingCards(context, ref, theme),
                    const SizedBox(height: AppSpacing.xl),

                    // Legal text
                    _buildLegal(context, theme),
                    const SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Close button
  // -------------------------------------------------------------------------

  Widget _buildCloseRow(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.sm,
          right: AppSpacing.lg,
        ),
        child: IconButton(
          icon: Icon(
            Icons.close,
            color: _textSecondary,
            size: 24,
          ),
          onPressed: () => context.pop(),
          style: IconButton.styleFrom(
            backgroundColor: _cardBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
              side: BorderSide(color: _cardBorder, width: 0.5),
            ),
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Contextual banner
  // -------------------------------------------------------------------------

  Widget _buildContextualBanner(ThemeData theme) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.amber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.button),
        border: Border.all(
          color: AppColors.amber.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock_outline,
            size: 20,
            color: AppColors.amber,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              _contextualBannerText!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.supplyWarn,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Header
  // -------------------------------------------------------------------------

  Widget _buildHeader(ThemeData theme) {
    return Column(
      children: [
        // Crown icon
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.amber,
                AppColors.amber.withValues(alpha: 0.7),
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.workspace_premium,
            color: Colors.white,
            size: 32,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Title
        Text(
          'Pharma Reminder Pro',
          style: theme.textTheme.displaySmall?.copyWith(
            color: _textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.sm),

        // Subtitle
        Text(
          'Gestisci i tuoi farmaci senza limiti',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: _textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // -------------------------------------------------------------------------
  // Feature comparison card
  // -------------------------------------------------------------------------

  Widget _buildFeatureComparison(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: _cardBorder, width: 0.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Table header
          _buildTableHeader(theme),

          // Feature rows
          for (int i = 0; i < _featureRows.length; i++)
            _buildFeatureRowWidget(theme, _featureRows[i], isAlt: i.isOdd),
        ],
      ),
    );
  }

  Widget _buildTableHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: _isDark
            ? Colors.white.withValues(alpha: 0.06)
            : AppColors.border.withValues(alpha: 0.3),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'Funzione',
              style: theme.textTheme.labelMedium?.copyWith(
                color: _textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _tierLabel(theme, 'Free'),
          _tierLabel(theme, 'Pro'),
          _tierLabel(theme, 'Famiglia'),
        ],
      ),
    );
  }

  Widget _tierLabel(ThemeData theme, String label) {
    return SizedBox(
      width: 56,
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: _textSecondary,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFeatureRowWidget(
    ThemeData theme,
    _FeatureRow row, {
    required bool isAlt,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      color: isAlt ? _rowAlt : Colors.transparent,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              row.label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: _textPrimary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          _checkIcon(row.free),
          _checkIcon(row.pro),
          _checkIcon(row.family),
        ],
      ),
    );
  }

  Widget _checkIcon(bool available) {
    return SizedBox(
      width: 56,
      child: Icon(
        available ? Icons.check_circle : Icons.remove_circle_outline,
        size: 18,
        color: available ? _checkColor : _crossColor,
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Pricing cards
  // -------------------------------------------------------------------------

  Widget _buildPricingCards(
    BuildContext context,
    WidgetRef ref,
    ThemeData theme,
  ) {
    return Row(
      children: [
        // Pro card
        Expanded(
          child: _PricingCard(
            tierName: 'Pro',
            price: '\u20AC2,99',
            period: '/mese',
            accentColor: AppColors.teal,
            isDark: _isDark,
            cardBg: _cardBg,
            cardBorder: _cardBorder,
            textPrimary: _textPrimary,
            textSecondary: _textSecondary,
            onTap: () {
              ref.read(subscriptionProvider.notifier).startTrial();
              _showTrialStarted(context);
              context.pop();
            },
          ),
        ),
        const SizedBox(width: AppSpacing.md),

        // Family card
        Expanded(
          child: _PricingCard(
            tierName: 'Famiglia',
            price: '\u20AC4,99',
            period: '/mese',
            accentColor: AppColors.blue,
            isDark: _isDark,
            cardBg: _cardBg,
            cardBorder: _cardBorder,
            textPrimary: _textPrimary,
            textSecondary: _textSecondary,
            isBestValue: true,
            onTap: () {
              ref
                  .read(subscriptionProvider.notifier)
                  .updateTier(SubscriptionTier.family);
              _showTrialStarted(context);
              context.pop();
            },
          ),
        ),
      ],
    );
  }

  void _showTrialStarted(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Prova gratuita di 7 giorni attivata!'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Legal footer
  // -------------------------------------------------------------------------

  Widget _buildLegal(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        Text(
          'Rinnovo automatico. Cancella quando vuoi.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: _textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _legalButton(
              context,
              theme,
              'Ripristina acquisti',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Ripristino acquisti in corso... (placeholder)',
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            _legalDivider(theme),
            _legalButton(
              context,
              theme,
              'Termini',
              onTap: () {
                // TODO: navigate to terms
              },
            ),
            _legalDivider(theme),
            _legalButton(
              context,
              theme,
              'Privacy',
              onTap: () {
                // TODO: navigate to privacy
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _legalButton(
    BuildContext context,
    ThemeData theme,
    String label, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: _isDark ? AppColors.cream.withValues(alpha: 0.5) : AppColors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _legalDivider(ThemeData theme) {
    return Text(
      '|',
      style: theme.textTheme.labelSmall?.copyWith(
        color: _textSecondary.withValues(alpha: 0.4),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Pricing card widget
// ---------------------------------------------------------------------------

class _PricingCard extends StatelessWidget {
  final String tierName;
  final String price;
  final String period;
  final Color accentColor;
  final bool isDark;
  final Color cardBg;
  final Color cardBorder;
  final Color textPrimary;
  final Color textSecondary;
  final bool isBestValue;
  final VoidCallback onTap;

  const _PricingCard({
    required this.tierName,
    required this.price,
    required this.period,
    required this.accentColor,
    required this.isDark,
    required this.cardBg,
    required this.cardBorder,
    required this.textPrimary,
    required this.textSecondary,
    this.isBestValue = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: isBestValue ? accentColor : cardBorder,
          width: isBestValue ? 1.5 : 0.5,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Best value badge
          if (isBestValue)
            Positioned(
              top: -10,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    'Miglior valore',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

          // Card content
          Padding(
            padding: EdgeInsets.only(
              top: isBestValue ? AppSpacing.xl : AppSpacing.lg,
              bottom: AppSpacing.lg,
              left: AppSpacing.lg,
              right: AppSpacing.lg,
            ),
            child: Column(
              children: [
                // Tier name
                Text(
                  tierName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),

                // Price
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      price,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      period,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),

                // CTA button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.md,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppRadius.button),
                      ),
                    ),
                    child: Text(
                      'Prova gratis 7 giorni',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Feature row data
// ---------------------------------------------------------------------------

class _FeatureRow {
  final String label;
  final bool free;
  final bool pro;
  final bool family;

  const _FeatureRow(
    this.label, {
    required this.free,
    required this.pro,
    required this.family,
  });
}
