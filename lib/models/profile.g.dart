// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileImpl _$$ProfileImplFromJson(Map<String, dynamic> json) =>
    _$ProfileImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      profileType:
          $enumDecodeNullable(_$ProfileTypeEnumMap, json['profile_type']) ??
          ProfileType.own,
      displayName: json['display_name'] as String,
      birthDate: json['birth_date'] == null
          ? null
          : DateTime.parse(json['birth_date'] as String),
      color: json['color'] as String?,
      emoji: json['emoji'] as String?,
      parentUserId: json['parent_user_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ProfileImplToJson(_$ProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'profile_type': _$ProfileTypeEnumMap[instance.profileType]!,
      'display_name': instance.displayName,
      'birth_date': instance.birthDate?.toIso8601String(),
      'color': instance.color,
      'emoji': instance.emoji,
      'parent_user_id': instance.parentUserId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$ProfileTypeEnumMap = {
  ProfileType.own: 'own',
  ProfileType.assisted: 'assisted',
  ProfileType.dependent: 'dependent',
};
