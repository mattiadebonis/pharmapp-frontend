import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/models.dart';

/// Data payload shared with native iOS/Android widgets.
///
/// The service serializes medication state into a shared JSON structure
/// that WidgetKit (iOS) and Glance (Android) can read.
///
/// Widget types from spec:
/// - **Small (Supply)**: single medication supply bar + days remaining
/// - **Small (Next Dose)**: next dose time + medication name
/// - **Small (Quick Count)**: 3 medication supply summaries
/// - **Medium (Today)**: today's dose list (up to 4)
/// - **Large (Dashboard)**: full overview
/// - **Lock Screen (Next)**: next dose time
/// - **Lock Screen (Supply)**: lowest supply days
/// - **Lock Screen (Progress)**: X/Y taken today
class WidgetDataService {
  /// Update all widget data from current medication state.
  ///
  /// Call this after any data change (bootstrap, medication CRUD, dose event).
  static Future<void> updateWidgetData({
    required List<Medication> medications,
    required List<DoseEvent> todayEvents,
    String? activeProfileName,
  }) async {
    final now = DateTime.now();
    final activeMeds =
        medications.where((m) => !m.isPaused && !m.isArchived).toList();

    // 1. Supply data (for supply widgets)
    final supplyData = activeMeds.map((m) {
      final rate = _dailyRate(m);
      final days = m.supply?.estimatedDaysRemaining(rate) ?? -1;
      final level = days <= 0
          ? 'critical'
          : days <= (m.supply?.refillThresholdDays ?? 7)
              ? 'warning'
              : 'ok';
      return {
        'id': m.id,
        'name': m.name,
        'color': m.color ?? '#1D9E75',
        'days_remaining': days,
        'level': level,
        'current_pills': m.supply?.currentPills ?? 0,
        'total_pills': m.supply?.pillsAtPurchase ?? 0,
      };
    }).toList();

    // Sort by urgency (lowest days first)
    supplyData.sort(
        (a, b) => (a['days_remaining'] as int).compareTo(b['days_remaining'] as int));

    // 2. Today's doses (for dose widgets)
    final takenCount =
        todayEvents.where((e) => e.status == DoseEventStatus.taken).length;
    final totalCount = todayEvents.length;
    final pendingEvents = todayEvents
        .where((e) => e.status == DoseEventStatus.pending)
        .toList()
      ..sort((a, b) => a.dueAt.compareTo(b.dueAt));

    final nextDose = pendingEvents.isNotEmpty ? pendingEvents.first : null;
    final nextDoseMed = nextDose != null
        ? activeMeds.where((m) => m.id == nextDose.medicationId).firstOrNull
        : null;

    final todayDoses = todayEvents.take(6).map((e) {
      final med = activeMeds.where((m) => m.id == e.medicationId).firstOrNull;
      return {
        'medication_name': med?.name ?? 'Sconosciuto',
        'medication_color': med?.color ?? '#1D9E75',
        'due_at': e.dueAt.toIso8601String(),
        'status': e.status.name,
      };
    }).toList();

    // 3. Build the shared JSON
    final widgetData = {
      'updated_at': now.toIso8601String(),
      'profile_name': activeProfileName ?? 'Io',
      'supply': supplyData,
      'lowest_supply_days':
          supplyData.isNotEmpty ? supplyData.first['days_remaining'] : -1,
      'lowest_supply_name':
          supplyData.isNotEmpty ? supplyData.first['name'] : null,
      'today_taken': takenCount,
      'today_total': totalCount,
      'next_dose_time': nextDose?.dueAt.toIso8601String(),
      'next_dose_medication': nextDoseMed?.name,
      'next_dose_color': nextDoseMed?.color ?? '#1D9E75',
      'today_doses': todayDoses,
    };

    // 4. Write to shared storage via home_widget
    // Note: home_widget is not yet added as a dependency.
    // When added, uncomment these lines:
    // await HomeWidget.saveWidgetData('widget_data', jsonEncode(widgetData));
    // await HomeWidget.updateWidget(
    //   iOSName: 'PharmaReminderWidget',
    //   androidName: 'PharmaReminderWidgetProvider',
    // );

    // For now, just store the last computed data in memory for debugging
    _lastWidgetData = widgetData;
  }

  /// Last computed widget data (for debugging).
  static Map<String, dynamic>? _lastWidgetData;
  static Map<String, dynamic>? get lastWidgetData => _lastWidgetData;

  /// Get the JSON string that would be sent to native widgets.
  static String? get lastWidgetDataJson =>
      _lastWidgetData != null ? jsonEncode(_lastWidgetData) : null;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  static double _dailyRate(Medication m) {
    double total = 0;
    for (final s in m.schedules) {
      if (!s.isActive) continue;
      total += s.pillsPerDose * s.times.length;
    }
    return total > 0 ? total : 1;
  }
}

/// Provider for the widget data service.
final widgetDataServiceProvider = Provider<WidgetDataService>((ref) {
  return WidgetDataService();
});
