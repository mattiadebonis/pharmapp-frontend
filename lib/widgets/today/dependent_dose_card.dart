import 'package:flutter/material.dart';

import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../common/supply_bar.dart';
import '../common/dose_progress_bar.dart';

/// Card for a dependent profile's dose in the Today view.
///
/// Displays:
/// - Colored left border (profile color)
/// - Header: avatar/emoji + "Marco . 6 anni" + time
/// - Medication info (name, dosage)
/// - Action button: `[Marco ha preso . 5ml]` + `[Rimanda]`
/// - Optional cycle progress bar for antibiotics / cycle meds
class DependentDoseCard extends StatelessWidget {
  const DependentDoseCard({
    super.key,
    required this.dependentProfile,
    required this.medication,
    this.currentDose,
    required this.onTaken,
    required this.onSnooze,
    this.onTap,
    this.scheduledTime,
    this.cycleDaysCurrent,
    this.cycleDaysTotal,
  });

  /// The dependent profile (child, elderly parent, etc.).
  final Profile dependentProfile;

  /// The medication for this dose.
  final Medication medication;

  /// Current pending dose event, if any.
  final DoseEvent? currentDose;

  /// Called when the user confirms the dependent took the dose.
  final VoidCallback onTaken;

  /// Called when the user taps "Rimanda".
  final VoidCallback onSnooze;

  /// Called when the card body is tapped.
  final VoidCallback? onTap;

  /// Formatted scheduled time (e.g. "08:00").
  final String? scheduledTime;

  /// Current day in a medication cycle (e.g., antibiotic day 3 of 7).
  /// If provided together with [cycleDaysTotal], shows a cycle progress bar.
  final int? cycleDaysCurrent;

  /// Total days of the medication cycle.
  final int? cycleDaysTotal;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Profile border color parsed from hex string, falling back to pink.
  Color get _profileColor {
    final hex = dependentProfile.color;
    if (hex != null && hex.isNotEmpty) {
      final cleaned = hex.replaceFirst('#', '');
      final value = int.tryParse(cleaned, radix: 16);
      if (value != null) {
        return Color(0xFF000000 | value);
      }
    }
    return AppColors.pink;
  }

  Color get _medDotColor {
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

  /// Compute age label from birthDate (e.g. "6 anni").
  String? get _ageLabel {
    final birth = dependentProfile.birthDate;
    if (birth == null) return null;
    final now = DateTime.now();
    int age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    if (age < 0) age = 0;
    if (age == 1) return '1 anno';
    return '$age anni';
  }

  /// Dosage label from the first active schedule (e.g. "5ml", "1 compressa").
  String get _dosageLabel {
    final active = medication.schedules.where((s) => s.isActive);
    if (active.isEmpty) return '';
    final dose = active.first.pillsPerDose;
    if (dose == dose.roundToDouble() && dose >= 1) {
      return '${dose.toInt()} cp';
    }
    return '${dose}ml';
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

  bool get _hasCycle =>
      cycleDaysCurrent != null && cycleDaysTotal != null && cycleDaysTotal! > 0;

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final supply = _supplyData;
    final profileName = dependentProfile.displayName;
    final takenLabel = '$profileName ha preso'
        '${_dosageLabel.isNotEmpty ? ' \u00b7 $_dosageLabel' : ''}';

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
              // ---- Colored left border ----
              Container(width: 4, color: _profileColor),

              // ---- Content ----
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---- Profile header ----
                      _buildProfileHeader(),

                      const SizedBox(height: AppSpacing.md),

                      // ---- Medication info ----
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _medDotColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              medication.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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

                      // ---- Cycle progress bar ----
                      if (_hasCycle) ...[
                        const SizedBox(height: AppSpacing.md),
                        DoseProgressBar(
                          completed: cycleDaysCurrent!,
                          total: cycleDaysTotal!,
                        ),
                      ],

                      // ---- Action buttons ----
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          // Primary: "[Nome] ha preso . dosage"
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: ElevatedButton(
                                onPressed: onTaken,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.ink,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        AppRadius.button),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                  ),
                                ),
                                child: Text(
                                  takenLabel,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          // Secondary: Rimanda
                          SizedBox(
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
                                  borderRadius: BorderRadius.circular(
                                      AppRadius.button),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg,
                                ),
                              ),
                              child: const Text(
                                'Rimanda',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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

  // ---------------------------------------------------------------------------
  // Sub-builders
  // ---------------------------------------------------------------------------

  Widget _buildProfileHeader() {
    final emoji = dependentProfile.emoji;
    final hasEmoji = emoji != null && emoji.isNotEmpty;
    final ageLabel = _ageLabel;

    return Row(
      children: [
        // Avatar
        if (hasEmoji)
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _profileColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 16)),
          )
        else
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _profileColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              _initials(dependentProfile.displayName),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _profileColor,
              ),
            ),
          ),
        const SizedBox(width: AppSpacing.sm),

        // Name + age
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: dependentProfile.displayName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                if (ageLabel != null) ...[
                  const TextSpan(
                    text: ' \u00b7 ',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.muted,
                    ),
                  ),
                  TextSpan(
                    text: ageLabel,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        // Time
        if (scheduledTime != null)
          Text(
            scheduledTime!,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.muted,
            ),
          ),
      ],
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length.clamp(0, 2)).toUpperCase();
  }
}
