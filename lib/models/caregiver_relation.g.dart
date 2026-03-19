// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'caregiver_relation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CaregiverRelationImpl _$$CaregiverRelationImplFromJson(
  Map<String, dynamic> json,
) => _$CaregiverRelationImpl(
  id: json['id'] as String,
  patientUserId: json['patient_user_id'] as String,
  caregiverUserId: json['caregiver_user_id'] as String?,
  inviteCode: json['invite_code'] as String,
  inviteExpiresAt: DateTime.parse(json['invite_expires_at'] as String),
  status:
      $enumDecodeNullable(_$CaregiverStatusEnumMap, json['status']) ??
      CaregiverStatus.pending,
  permissions:
      (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['view', 'update_stock'],
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$$CaregiverRelationImplToJson(
  _$CaregiverRelationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'patient_user_id': instance.patientUserId,
  'caregiver_user_id': instance.caregiverUserId,
  'invite_code': instance.inviteCode,
  'invite_expires_at': instance.inviteExpiresAt.toIso8601String(),
  'status': _$CaregiverStatusEnumMap[instance.status]!,
  'permissions': instance.permissions,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$CaregiverStatusEnumMap = {
  CaregiverStatus.pending: 'pending',
  CaregiverStatus.active: 'active',
  CaregiverStatus.revoked: 'revoked',
};
