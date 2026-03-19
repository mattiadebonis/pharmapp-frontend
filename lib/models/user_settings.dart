import 'package:freezed_annotation/freezed_annotation.dart';

import 'medication.dart' show TrackingMode;

part 'user_settings.freezed.dart';
part 'user_settings.g.dart';

@freezed
class UserSettings with _$UserSettings {
  const factory UserSettings({
    required String userId,
    @Default('it') String catalogCountry,
    @Default(7) int defaultRefillThreshold,
    @Default(TrackingMode.passive) TrackingMode defaultTrackingMode,
    @Default(10) int defaultSnoozeMinutes,
    @Default(120) int graceMinutes,
    @Default(true) bool notifyCaregivers,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}
