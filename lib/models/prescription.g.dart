// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prescription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrescriptionImpl _$$PrescriptionImplFromJson(Map<String, dynamic> json) =>
    _$PrescriptionImpl(
      id: json['id'] as String,
      medicationId: json['medication_id'] as String,
      doctorId: json['doctor_id'] as String?,
      prescriptionType:
          $enumDecodeNullable(
            _$PrescriptionTypeEnumMap,
            json['prescription_type'],
          ) ??
          PrescriptionType.ricettaRossa,
      issuedDate: DateTime.parse(json['issued_date'] as String),
      expiryDate: DateTime.parse(json['expiry_date'] as String),
      totalPackages: (json['total_packages'] as num?)?.toInt() ?? 1,
      remainingPackages: (json['remaining_packages'] as num?)?.toInt() ?? 1,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PrescriptionImplToJson(
  _$PrescriptionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'medication_id': instance.medicationId,
  'doctor_id': instance.doctorId,
  'prescription_type': _$PrescriptionTypeEnumMap[instance.prescriptionType]!,
  'issued_date': instance.issuedDate.toIso8601String(),
  'expiry_date': instance.expiryDate.toIso8601String(),
  'total_packages': instance.totalPackages,
  'remaining_packages': instance.remainingPackages,
  'notes': instance.notes,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$PrescriptionTypeEnumMap = {
  PrescriptionType.ricettaRossa: 'ricetta_rossa',
  PrescriptionType.ricettaBianca: 'ricetta_bianca',
  PrescriptionType.specialist: 'specialist',
};
