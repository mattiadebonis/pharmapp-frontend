import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/models.dart';
import 'notification_service.dart';

/// Schedules local notifications for dose reminders and refill alerts.
///
/// This scheduler is called:
/// - After bootstrap sync (reschedule all)
/// - After adding/editing a medication
/// - After changing notification settings
class DoseScheduler {
  /// Reschedule all notifications for all medications.
  ///
  /// Pattern: cancel all -> rebuild from current data.
  static Future<void> rescheduleAll(List<Medication> medications) async {
    await NotificationService.cancelAll();

    for (final med in medications) {
      if (med.isPaused || med.isArchived) continue;
      await _scheduleForMedication(med);
    }
  }

  /// Schedule notifications for a single medication.
  static Future<void> scheduleForMedication(Medication med) async {
    if (med.isPaused || med.isArchived) return;
    await _cancelForMedication(med);
    await _scheduleForMedication(med);
  }

  /// Cancel all notifications for a specific medication.
  static Future<void> cancelForMedication(Medication med) async {
    await _cancelForMedication(med);
  }

  // ---------------------------------------------------------------------------
  // Internal scheduling logic
  // ---------------------------------------------------------------------------

  static Future<void> _scheduleForMedication(Medication med) async {
    // 1. Refill alerts (for all tracking modes)
    _scheduleRefillAlert(med);

    // 2. Dose reminders (only for active tracking mode)
    if (med.trackingMode == TrackingMode.active) {
      _scheduleDoseReminders(med);
    }
  }

  /// Schedule refill alert when supply is low.
  static Future<void> _scheduleRefillAlert(Medication med) async {
    final supply = med.supply;
    if (supply == null) return;

    final dailyRate = _dailyPillRate(med);
    if (dailyRate <= 0) return;

    final daysRemaining = supply.estimatedDaysRemaining(dailyRate);
    final threshold = supply.refillThresholdDays;

    if (daysRemaining <= threshold) {
      // Already below threshold — show immediately
      await NotificationService.show(
        id: _refillNotifId(med.id),
        title: 'Scorte in esaurimento',
        body: '${med.name}: ~$daysRemaining giorni rimanenti. '
            'Riordina per non restare senza!',
        channel: NotificationChannels.refill,
        payload: 'medication:${med.id}',
      );
    } else {
      // Schedule for when we'll hit the threshold
      final daysUntilAlert = daysRemaining - threshold;
      final alertDate = DateTime.now().add(Duration(days: daysUntilAlert));

      // Schedule at 9:00 AM on the alert day
      final scheduledAt = DateTime(
        alertDate.year,
        alertDate.month,
        alertDate.day,
        9,
        0,
      );

      // Only schedule if in the future
      if (scheduledAt.isAfter(DateTime.now())) {
        await NotificationService.schedule(
          id: _refillNotifId(med.id),
          title: 'Scorte in esaurimento',
          body: '${med.name}: ~$threshold giorni rimanenti. '
              'Riordina per non restare senza!',
          channel: NotificationChannels.refill,
          scheduledAt: scheduledAt,
          payload: 'medication:${med.id}',
        );
      }
    }
  }

  /// Schedule dose reminders for the next 7 days (active mode only).
  static Future<void> _scheduleDoseReminders(Medication med) async {
    for (final schedule in med.schedules) {
      if (!schedule.isActive) continue;
      if (schedule.notificationsSilenced) continue;

      // Only handle 'scheduled' type for now
      if (schedule.scheduleType != ScheduleType.scheduled) continue;

      // Parse the times list
      final times = schedule.times;
      if (times.isEmpty) continue;

      // Schedule for next 7 days
      final now = DateTime.now();
      for (int dayOffset = 0; dayOffset < 7; dayOffset++) {
        final day = now.add(Duration(days: dayOffset));

        for (int i = 0; i < times.length; i++) {
          final timeEntry = times[i];
          final timeStr = timeEntry['time'] as String? ?? '08:00';
          final parts = timeStr.split(':');
          final hour = int.tryParse(parts[0]) ?? 8;
          final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

          final scheduledAt = DateTime(
            day.year,
            day.month,
            day.day,
            hour,
            minute,
          );

          // Only schedule future notifications
          if (scheduledAt.isBefore(now)) continue;

          final pillsText = schedule.pillsPerDose == 1
              ? '1 compressa'
              : '${schedule.pillsPerDose.toStringAsFixed(schedule.pillsPerDose.truncateToDouble() == schedule.pillsPerDose ? 0 : 1)} compresse';

          final label = timeEntry['label'] as String?;
          final bodyText = label != null
              ? '${med.name} \u2014 $pillsText ($label)'
              : '${med.name} \u2014 $pillsText';

          await NotificationService.schedule(
            id: _doseNotifId(med.id, dayOffset, i),
            title: 'Promemoria dose',
            body: bodyText,
            channel: NotificationChannels.doseActive,
            scheduledAt: scheduledAt,
            payload: 'dose:${med.id}:${schedule.id}',
          );
        }
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Cancel helpers
  // ---------------------------------------------------------------------------

  static Future<void> _cancelForMedication(Medication med) async {
    // Cancel refill notification
    await NotificationService.cancel(_refillNotifId(med.id));

    // Cancel dose notifications (7 days x up to 10 times per day)
    for (int day = 0; day < 7; day++) {
      for (int time = 0; time < 10; time++) {
        await NotificationService.cancel(_doseNotifId(med.id, day, time));
      }
    }
  }

  // ---------------------------------------------------------------------------
  // ID generation (deterministic for cancel)
  // ---------------------------------------------------------------------------

  /// Generate a deterministic notification ID from a medication ID.
  /// Uses hashCode which is stable within a process but varies across runs —
  /// for production, use a proper hashing. This is fine for local notifs.
  static int _refillNotifId(String medicationId) {
    return medicationId.hashCode & 0x7FFFFFFF; // positive int
  }

  static int _doseNotifId(String medicationId, int dayOffset, int timeIndex) {
    return ('$medicationId:$dayOffset:$timeIndex'.hashCode) & 0x7FFFFFFF;
  }

  // ---------------------------------------------------------------------------
  // Daily pill rate calculation
  // ---------------------------------------------------------------------------

  static double _dailyPillRate(Medication med) {
    double total = 0;
    for (final s in med.schedules) {
      if (!s.isActive) continue;
      total += s.pillsPerDose * s.times.length;
    }
    return total;
  }
}

/// Provider for DoseScheduler (stateless, so just a simple provider).
final doseSchedulerProvider = Provider<DoseScheduler>((ref) {
  return DoseScheduler();
});
