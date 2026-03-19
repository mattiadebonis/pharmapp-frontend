import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

// ---------------------------------------------------------------------------
// Notification categories
// ---------------------------------------------------------------------------

/// The 5 notification categories from spec.
class NotificationChannels {
  NotificationChannels._();

  static const String dosePassive = 'dose_passive';
  static const String doseActive = 'dose_active';
  static const String refill = 'refill';
  static const String caregiver = 'caregiver';
  static const String dependentDose = 'dependent_dose';
}

// ---------------------------------------------------------------------------
// Action IDs (for inline actions)
// ---------------------------------------------------------------------------

class NotificationActions {
  NotificationActions._();

  static const String taken = 'TAKEN';        // "Ho preso"
  static const String snooze = 'SNOOZE';      // "Rimanda 30 min"
  static const String reordered = 'REORDERED'; // "Ho riordinato"
  static const String dismiss = 'DISMISS';     // dismiss
}

// ---------------------------------------------------------------------------
// Callback for notification tap/action (must be top-level)
// ---------------------------------------------------------------------------

/// Called when user taps a notification or an action button.
/// Must be a top-level function for flutter_local_notifications.
@pragma('vm:entry-point')
void onNotificationResponse(NotificationResponse response) {
  // Store in a static so the app can react when foregrounded.
  NotificationService._pendingResponse = response;
}

// ---------------------------------------------------------------------------
// NotificationService
// ---------------------------------------------------------------------------

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static NotificationResponse? _pendingResponse;

  /// Check and consume any pending notification response.
  static NotificationResponse? consumePendingResponse() {
    final r = _pendingResponse;
    _pendingResponse = null;
    return r;
  }

  /// Initialize the notification plugin + timezone data.
  static Future<void> init() async {
    // Timezone
    tz.initializeTimeZones();

    // Android settings
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS/macOS settings
    final darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: <DarwinNotificationCategory>[
        DarwinNotificationCategory(
          NotificationChannels.doseActive,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(NotificationActions.taken, 'Ho preso'),
            DarwinNotificationAction.plain(NotificationActions.snooze, 'Rimanda'),
          ],
        ),
        DarwinNotificationCategory(
          NotificationChannels.refill,
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(NotificationActions.reordered, 'Ho riordinato'),
            DarwinNotificationAction.plain(NotificationActions.dismiss, 'OK'),
          ],
        ),
      ],
    );

    final initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: onNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: onNotificationResponse,
    );

    // Create Android notification channels
    if (Platform.isAndroid) {
      await _createAndroidChannels();
    }
  }

  /// Request notification permission (iOS 10+, Android 13+).
  static Future<bool> requestPermission() async {
    if (Platform.isIOS) {
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final granted = await ios?.requestPermissions(
        alert: true,
        badge: false, // spec: NO badge
        sound: true,
      );
      return granted ?? false;
    }
    if (Platform.isAndroid) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final granted = await android?.requestNotificationsPermission();
      return granted ?? false;
    }
    return false;
  }

  // ---------------------------------------------------------------------------
  // Show immediate notification
  // ---------------------------------------------------------------------------

  /// Show an immediate notification.
  static Future<void> show({
    required int id,
    required String title,
    required String body,
    required String channel,
    String? payload,
  }) async {
    await _plugin.show(
      id,
      title,
      body,
      _detailsForChannel(channel),
      payload: payload,
    );
  }

  // ---------------------------------------------------------------------------
  // Schedule notification
  // ---------------------------------------------------------------------------

  /// Schedule a notification at a specific time.
  static Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required String channel,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledAt, tz.local),
      _detailsForChannel(channel),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  // ---------------------------------------------------------------------------
  // Cancel
  // ---------------------------------------------------------------------------

  /// Cancel a single notification by id.
  static Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }

  /// Cancel all notifications.
  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  static NotificationDetails _detailsForChannel(String channel) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channel,
        _channelName(channel),
        channelDescription: _channelDescription(channel),
        importance: _channelImportance(channel),
        priority: _channelPriority(channel),
        playSound: true,
        enableVibration: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: false, // spec: NO badge
        presentSound: true,
      ),
    );
  }

  static String _channelName(String channel) {
    switch (channel) {
      case NotificationChannels.dosePassive:
        return 'Promemoria scorte';
      case NotificationChannels.doseActive:
        return 'Promemoria dosi';
      case NotificationChannels.refill:
        return 'Rifornimento';
      case NotificationChannels.caregiver:
        return 'Caregiver';
      case NotificationChannels.dependentDose:
        return 'Dosi assistiti';
      default:
        return 'Notifiche';
    }
  }

  static String _channelDescription(String channel) {
    switch (channel) {
      case NotificationChannels.dosePassive:
        return 'Notifiche sulle scorte in esaurimento';
      case NotificationChannels.doseActive:
        return 'Promemoria per assumere i farmaci';
      case NotificationChannels.refill:
        return 'Avvisi per riordinare i farmaci';
      case NotificationChannels.caregiver:
        return 'Notifiche dal caregiver';
      case NotificationChannels.dependentDose:
        return 'Notifiche per farmaci degli assistiti';
      default:
        return 'Notifiche generiche';
    }
  }

  static Importance _channelImportance(String channel) {
    switch (channel) {
      case NotificationChannels.doseActive:
      case NotificationChannels.dependentDose:
        return Importance.high;
      case NotificationChannels.refill:
        return Importance.defaultImportance;
      default:
        return Importance.low;
    }
  }

  static Priority _channelPriority(String channel) {
    switch (channel) {
      case NotificationChannels.doseActive:
      case NotificationChannels.dependentDose:
        return Priority.high;
      default:
        return Priority.defaultPriority;
    }
  }

  static Future<void> _createAndroidChannels() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;

    const channels = [
      AndroidNotificationChannel(
        NotificationChannels.dosePassive,
        'Promemoria scorte',
        description: 'Notifiche sulle scorte in esaurimento',
        importance: Importance.low,
      ),
      AndroidNotificationChannel(
        NotificationChannels.doseActive,
        'Promemoria dosi',
        description: 'Promemoria per assumere i farmaci',
        importance: Importance.high,
      ),
      AndroidNotificationChannel(
        NotificationChannels.refill,
        'Rifornimento',
        description: 'Avvisi per riordinare i farmaci',
        importance: Importance.defaultImportance,
      ),
      AndroidNotificationChannel(
        NotificationChannels.caregiver,
        'Caregiver',
        description: 'Notifiche dal caregiver',
        importance: Importance.defaultImportance,
      ),
      AndroidNotificationChannel(
        NotificationChannels.dependentDose,
        'Dosi assistiti',
        description: 'Notifiche per farmaci degli assistiti',
        importance: Importance.high,
      ),
    ];

    for (final ch in channels) {
      await android.createNotificationChannel(ch);
    }
  }
}

/// Provider — just exposes the static service for convenience.
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});
