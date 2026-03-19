import 'package:flutter/material.dart';

import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../common/supply_bar.dart';

/// Card for a passive-tracking medication in the Today view.
///
/// Displays:
/// - Colored dot + medication name + scheduled time
/// - Supply bar (if supply data is available)
/// - Footer with next-dose info and optional "Attiva conferma dose" link
/// - NO action buttons (passive mode)
class PassiveDoseCard extends StatelessWidget {
  const PassiveDoseCard({
    super.key,
    required this.medication,
    this.scheduledTime,
    this.nextDoseLabel,
    this.onTap,
    this.onActivateTracking,
  });

  /// The medication to display.
  final Medication medication;

  /// Formatted scheduled time string (e.g. "08:00"). If null, shows "---".
  final String? scheduledTime;

  /// Label for the next dose line, e.g. "Prossima: domani 08:00".
  /// If null, the footer line is hidden.
  final String? nextDoseLabel;

  /// Called when the entire card is tapped.
  final VoidCallback? onTap;

  /// Called when "Attiva conferma dose" link is tapped.
  final VoidCallback? onActivateTracking;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Medication dot color parsed from hex string, falling back to teal.
  Color get _dotColor {
    final hex = medication.color;
    if (hex != null && hex.isNotEmpty) {
      final cleaned = hex.replaceFirst('#', '');
      final value = int.tryParse(cleaned, radix: 16);
      if (value != null) {
        return Color(0xFF000000 | value);
      }
    }
    return AppColors.teal;
  }

  /// Compute pills per day from active schedules.
  double get _pillsPerDay {
    final active = medication.schedules.where((s) => s.isActive);
    if (active.isEmpty) return 1;
    return active.fold<double>(
      0,
      (sum, s) => sum + s.pillsPerDose * s.times.length,
    );
  }

  /// Compute supply data for the bar.
  ({int daysRemaining, int totalDays, SupplyLevel level})? get _supplyData {
    final supply = medication.supply;
    if (supply == null) return null;

    final ppd = _pillsPerDay;
    final daysRemaining = supply.estimatedDaysRemaining(ppd);
    final totalDays = ppd > 0
        ? (supply.pillsAtPurchase / ppd).floor()
        : 999;
    final level = supply.level(ppd);

    return (
      daysRemaining: daysRemaining,
      totalDays: totalDays,
      level: level,
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final supply = _supplyData;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---- Header: dot + name + time ----
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    medication.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  scheduledTime ?? '---',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),

            // ---- Supply bar ----
            if (supply != null) ...[
              const SizedBox(height: AppSpacing.md),
              SupplyBar(
                daysRemaining: supply.daysRemaining,
                totalDays: supply.totalDays,
                level: supply.level,
              ),
            ],

            // ---- Footer ----
            if (nextDoseLabel != null || onActivateTracking != null) ...[
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (nextDoseLabel != null)
                    Text(
                      nextDoseLabel!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.muted,
                      ),
                    ),
                  if (onActivateTracking != null)
                    GestureDetector(
                      onTap: onActivateTracking,
                      child: const Text(
                        'Attiva conferma dose',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blue,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
