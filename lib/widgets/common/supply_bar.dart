import 'package:flutter/material.dart';

import '../../models/supply.dart';
import '../../theme/app_theme.dart';

/// Horizontal bar showing medication supply status.
///
/// The bar width is proportional to [daysRemaining] / [totalDays].
/// Color is derived from [level]: green for ok, amber for warning,
/// red for critical. The label "X giorni" is shown on the right.
class SupplyBar extends StatelessWidget {
  const SupplyBar({
    super.key,
    required this.daysRemaining,
    required this.totalDays,
    required this.level,
    this.height = 6,
    this.showLabel = true,
  });

  /// Estimated days of medication remaining.
  final int daysRemaining;

  /// Total days that the full supply covers (used to compute fill ratio).
  final int totalDays;

  /// Current supply level (ok / warning / critical).
  final SupplyLevel level;

  /// Height of the progress track. Defaults to 6.
  final double height;

  /// Whether to show the "X giorni" text label. Defaults to true.
  final bool showLabel;

  // ---------------------------------------------------------------------------
  // Color mapping
  // ---------------------------------------------------------------------------

  Color get _fillColor {
    switch (level) {
      case SupplyLevel.ok:
        return AppColors.supplyOk;
      case SupplyLevel.warning:
        return AppColors.supplyWarn;
      case SupplyLevel.critical:
        return AppColors.supplyCritical;
    }
  }

  Color get _trackColor {
    switch (level) {
      case SupplyLevel.ok:
        return AppColors.supplyOk.withValues(alpha: 0.12);
      case SupplyLevel.warning:
        return AppColors.supplyWarn.withValues(alpha: 0.12);
      case SupplyLevel.critical:
        return AppColors.supplyCritical.withValues(alpha: 0.12);
    }
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final ratio = totalDays > 0
        ? (daysRemaining / totalDays).clamp(0.0, 1.0)
        : 0.0;

    final labelText = daysRemaining == 1
        ? '1 giorno'
        : '$daysRemaining giorni';

    if (!showLabel) {
      return _buildBar(ratio);
    }

    return Row(
      children: [
        Expanded(child: _buildBar(ratio)),
        const SizedBox(width: AppSpacing.sm),
        Text(
          labelText,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: _fillColor,
          ),
        ),
      ],
    );
  }

  Widget _buildBar(double ratio) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: SizedBox(
        height: height,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final fillWidth = constraints.maxWidth * ratio;
            return Stack(
              children: [
                // Track
                Container(
                  width: double.infinity,
                  height: height,
                  color: _trackColor,
                ),
                // Fill
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                  width: fillWidth,
                  height: height,
                  decoration: BoxDecoration(
                    color: _fillColor,
                    borderRadius: BorderRadius.circular(height / 2),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
