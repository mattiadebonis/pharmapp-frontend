// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSettingsImpl _$$UserSettingsImplFromJson(Map<String, dynamic> json) =>
    _$UserSettingsImpl(
      userId: json['user_id'] as String,
      catalogCountry: json['catalog_country'] as String? ?? 'it',
      defaultRefillThreshold:
          (json['default_refill_threshold'] as num?)?.toInt() ?? 7,
      defaultTrackingMode:
          $enumDecodeNullable(
            _$TrackingModeEnumMap,
            json['default_tracking_mode'],
          ) ??
          TrackingMode.passive,
      defaultSnoozeMinutes:
          (json['default_snooze_minutes'] as num?)?.toInt() ?? 10,
      graceMinutes: (json['grace_minutes'] as num?)?.toInt() ?? 120,
      notifyCaregivers: json['notify_caregivers'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UserSettingsImplToJson(
  _$UserSettingsImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'catalog_country': instance.catalogCountry,
  'default_refill_threshold': instance.defaultRefillThreshold,
  'default_tracking_mode': _$TrackingModeEnumMap[instance.defaultTrackingMode]!,
  'default_snooze_minutes': instance.defaultSnoozeMinutes,
  'grace_minutes': instance.graceMinutes,
  'notify_caregivers': instance.notifyCaregivers,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$TrackingModeEnumMap = {
  TrackingMode.passive: 'passive',
  TrackingMode.active: 'active',
};
