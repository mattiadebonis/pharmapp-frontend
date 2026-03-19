// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dose_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoseEventImpl _$$DoseEventImplFromJson(Map<String, dynamic> json) =>
    _$DoseEventImpl(
      id: json['id'] as String,
      medicationId: json['medication_id'] as String,
      dosingScheduleId: json['dosing_schedule_id'] as String?,
      profileId: json['profile_id'] as String,
      dueAt: DateTime.parse(json['due_at'] as String),
      takenAt: json['taken_at'] == null
          ? null
          : DateTime.parse(json['taken_at'] as String),
      status:
          $enumDecodeNullable(_$DoseEventStatusEnumMap, json['status']) ??
          DoseEventStatus.pending,
      snoozeCount: (json['snooze_count'] as num?)?.toInt() ?? 0,
      actorUserId: json['actor_user_id'] as String?,
      actorDeviceId: json['actor_device_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$DoseEventImplToJson(_$DoseEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medication_id': instance.medicationId,
      'dosing_schedule_id': instance.dosingScheduleId,
      'profile_id': instance.profileId,
      'due_at': instance.dueAt.toIso8601String(),
      'taken_at': instance.takenAt?.toIso8601String(),
      'status': _$DoseEventStatusEnumMap[instance.status]!,
      'snooze_count': instance.snoozeCount,
      'actor_user_id': instance.actorUserId,
      'actor_device_id': instance.actorDeviceId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$DoseEventStatusEnumMap = {
  DoseEventStatus.pending: 'pending',
  DoseEventStatus.taken: 'taken',
  DoseEventStatus.missed: 'missed',
  DoseEventStatus.skipped: 'skipped',
  DoseEventStatus.snoozed: 'snoozed',
};
