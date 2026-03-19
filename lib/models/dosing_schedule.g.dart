// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosing_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DosingScheduleImpl _$$DosingScheduleImplFromJson(Map<String, dynamic> json) =>
    _$DosingScheduleImpl(
      id: json['id'] as String,
      medicationId: json['medication_id'] as String,
      scheduleType:
          $enumDecodeNullable(_$ScheduleTypeEnumMap, json['schedule_type']) ??
          ScheduleType.scheduled,
      times:
          (json['times'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      pillsPerDose: (json['pills_per_dose'] as num?)?.toDouble() ?? 1.0,
      maxPerDay: (json['max_per_day'] as num?)?.toInt(),
      minIntervalHours: (json['min_interval_hours'] as num?)?.toInt(),
      condition: json['condition'] as String?,
      cycleDays: (json['cycle_days'] as num?)?.toInt(),
      cycleStartDate: json['cycle_start_date'] == null
          ? null
          : DateTime.parse(json['cycle_start_date'] as String),
      taperingSteps: (json['tapering_steps'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      rrule: json['rrule'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      importance:
          $enumDecodeNullable(_$ImportanceEnumMap, json['importance']) ??
          Importance.standard,
      notificationLevel:
          $enumDecodeNullable(
            _$NotificationLevelEnumMap,
            json['notification_level'],
          ) ??
          NotificationLevel.normal,
      snoozeMinutes: (json['snooze_minutes'] as num?)?.toInt() ?? 10,
      notificationsSilenced: json['notifications_silenced'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$DosingScheduleImplToJson(
  _$DosingScheduleImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'medication_id': instance.medicationId,
  'schedule_type': _$ScheduleTypeEnumMap[instance.scheduleType]!,
  'times': instance.times,
  'pills_per_dose': instance.pillsPerDose,
  'max_per_day': instance.maxPerDay,
  'min_interval_hours': instance.minIntervalHours,
  'condition': instance.condition,
  'cycle_days': instance.cycleDays,
  'cycle_start_date': instance.cycleStartDate?.toIso8601String(),
  'tapering_steps': instance.taperingSteps,
  'rrule': instance.rrule,
  'is_active': instance.isActive,
  'importance': _$ImportanceEnumMap[instance.importance]!,
  'notification_level': _$NotificationLevelEnumMap[instance.notificationLevel]!,
  'snooze_minutes': instance.snoozeMinutes,
  'notifications_silenced': instance.notificationsSilenced,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$ScheduleTypeEnumMap = {
  ScheduleType.scheduled: 'scheduled',
  ScheduleType.asNeeded: 'as_needed',
  ScheduleType.cycle: 'cycle',
  ScheduleType.tapering: 'tapering',
};

const _$ImportanceEnumMap = {
  Importance.vital: 'vital',
  Importance.essential: 'essential',
  Importance.standard: 'standard',
};

const _$NotificationLevelEnumMap = {
  NotificationLevel.normal: 'normal',
  NotificationLevel.alarm: 'alarm',
};
