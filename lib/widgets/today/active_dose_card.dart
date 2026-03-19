import 'package:flutter/material.dart';

import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../common/supply_bar.dart';

/// Card for an active-tracking medication in the Today view.
///
/// Displays:
/// - Colored dot + medication name + "Adesso" or time
/// - Notes / instructions line (if present)
/// - Supply bar (if supply data is available)
/// - Two action buttons: `[Ho preso]` (filled) + `[Rimanda]` (outlined)
class ActiveDoseCard extends StatelessWidget {
  const ActiveDoseCard({
    super.key,
    required this.medication,
    this.currentDose,
    required this.onTaken,
    required this.onSnooze,
    this.onTap,
    this.scheduledTime,
    this.isNow = false,
  });

  /// The medication to display.
  final Medication medication;

  /// Current pending dose event, if any. Used for contextual display.
  final DoseEvent? currentDose;

  /// Called when the user taps "Ho preso".
  final VoidCallback onTaken;

  /// Called when the user taps "Rimanda".
  final VoidCallback onSnooze;

  /// Called when the entire card body is tapped (navigate to detail).
  final VoidCallback? onTap;

  /// Formatted scheduled time string (e.g. "08:00").
  final String? scheduledTime;

  /// If true, shows "Adesso" instead of the scheduled time.
  final bool isNow;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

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

  double get _pillsPerDay {
    final active = medication.schedules.where((s) => s.isActive);
    if (active.isEmpty) return 1;
    return active.fold<double>(
      0,
      (sum, s) => sum + s.pillsPerDose * s.times.length,
    );
  }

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
    final timeLabel = isNow ? 'Adesso' : (scheduledTime ?? '---');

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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: isNow
                        ? AppColors.teal.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    timeLabel,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isNow ? FontWeight.w600 : FontWeight.w500,
                      color: isNow ? AppColors.teal : AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),

            // ---- Notes / instructions ----
            if (medication.notes != null &&
                medication.notes!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                medication.notes!,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.muted,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],

            // ---- Supply bar ----
            if (supply != null) ...[
              const SizedBox(height: AppSpacing.md),
              SupplyBar(
                daysRemaining: supply.daysRemaining,
                totalDays: supply.totalDays,
                level: supply.level,
              ),
            ],

            // ---- Action buttons ----
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                // Primary: Ho preso
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: onTaken,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppRadius.button),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text(
                        'Ho preso',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                // Secondary: Rimanda
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: onSnooze,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        side: const BorderSide(
                          color: AppColors.border,
                          width: 0.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppRadius.button),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text(
                        'Rimanda',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
