// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MedicationImpl _$$MedicationImplFromJson(Map<String, dynamic> json) =>
    _$MedicationImpl(
      id: json['id'] as String,
      profileId: json['profile_id'] as String,
      catalogProductKey: json['catalog_product_key'] as String?,
      catalogCountry: json['catalog_country'] as String?,
      name: json['name'] as String,
      principle: json['principle'] as String?,
      color: json['color'] as String?,
      category:
          $enumDecodeNullable(_$MedicationCategoryEnumMap, json['category']) ??
          MedicationCategory.farmaco,
      trackingMode:
          $enumDecodeNullable(_$TrackingModeEnumMap, json['tracking_mode']) ??
          TrackingMode.passive,
      requiresPrescription: json['requires_prescription'] as bool? ?? false,
      isPaused: json['is_paused'] as bool? ?? false,
      isArchived: json['is_archived'] as bool? ?? false,
      sharedWithCaregiver: json['shared_with_caregiver'] as bool? ?? false,
      imageUrl: json['image_url'] as String?,
      notes: json['notes'] as String?,
      catalogSnapshot: json['catalog_snapshot'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      schedules:
          (json['schedules'] as List<dynamic>?)
              ?.map((e) => DosingSchedule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      supply: json['supply'] == null
          ? null
          : Supply.fromJson(json['supply'] as Map<String, dynamic>),
      prescriptions:
          (json['prescriptions'] as List<dynamic>?)
              ?.map((e) => Prescription.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$MedicationImplToJson(_$MedicationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile_id': instance.profileId,
      'catalog_product_key': instance.catalogProductKey,
      'catalog_country': instance.catalogCountry,
      'name': instance.name,
      'principle': instance.principle,
      'color': instance.color,
      'category': _$MedicationCategoryEnumMap[instance.category]!,
      'tracking_mode': _$TrackingModeEnumMap[instance.trackingMode]!,
      'requires_prescription': instance.requiresPrescription,
      'is_paused': instance.isPaused,
      'is_archived': instance.isArchived,
      'shared_with_caregiver': instance.sharedWithCaregiver,
      'image_url': instance.imageUrl,
      'notes': instance.notes,
      'catalog_snapshot': instance.catalogSnapshot,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'schedules': instance.schedules.map((e) => e.toJson()).toList(),
      'supply': instance.supply?.toJson(),
      'prescriptions': instance.prescriptions.map((e) => e.toJson()).toList(),
    };

const _$MedicationCategoryEnumMap = {
  MedicationCategory.farmaco: 'farmaco',
  MedicationCategory.otc: 'otc',
  MedicationCategory.integratore: 'integratore',
};

const _$TrackingModeEnumMap = {
  TrackingMode.passive: 'passive',
  TrackingMode.active: 'active',
};
