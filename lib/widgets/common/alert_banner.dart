import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// Alert card with a colored left border.
///
/// Typical colors:
/// - Amber for prescription expiry
/// - Orange for critical stock
/// - Grey ([AppColors.muted]) for low stock warnings
///
/// Shows an icon, [title], [subtitle], and an optional CTA button.
class AlertBanner extends StatelessWidget {
  const AlertBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    this.icon,
    this.ctaText,
    this.onCtaTap,
    this.onTap,
  });

  /// Primary message.
  final String title;

  /// Secondary descriptive text.
  final String subtitle;

  /// Color used for the left border stripe and default icon tint.
  final Color accentColor;

  /// Leading icon. If omitted a sensible default (warning) is used.
  final IconData? icon;

  /// Optional call-to-action label shown as a text button on the right.
  final String? ctaText;

  /// Called when the CTA button is tapped.
  final VoidCallback? onCtaTap;

  /// Called when the entire banner is tapped (outside the CTA).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Colored left stripe
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.card),
                    bottomLeft: Radius.circular(AppRadius.card),
                  ),
                ),
              ),

              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          icon ?? Icons.warning_amber_rounded,
                          size: 20,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),

                      // Text
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.muted,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // CTA button
                      if (ctaText != null) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _CtaButton(
                          text: ctaText!,
                          color: accentColor,
                          onTap: onCtaTap,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private CTA button
// ---------------------------------------------------------------------------

class _CtaButton extends StatelessWidget {
  const _CtaButton({
    required this.text,
    required this.color,
    this.onTap,
  });

  final String text;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}
