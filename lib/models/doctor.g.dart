// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoctorImpl _$$DoctorImplFromJson(Map<String, dynamic> json) => _$DoctorImpl(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  name: json['name'] as String,
  surname: json['surname'] as String?,
  specialization: json['specialization'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  address: json['address'] as String?,
  scheduleJson: json['schedule_json'] as Map<String, dynamic>?,
  secretaryName: json['secretary_name'] as String?,
  secretaryEmail: json['secretary_email'] as String?,
  secretaryPhone: json['secretary_phone'] as String?,
  secretaryScheduleJson:
      json['secretary_schedule_json'] as Map<String, dynamic>?,
  prescriptionMessageTemplate: json['prescription_message_template'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$$DoctorImplToJson(_$DoctorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'surname': instance.surname,
      'specialization': instance.specialization,
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'schedule_json': instance.scheduleJson,
      'secretary_name': instance.secretaryName,
      'secretary_email': instance.secretaryEmail,
      'secretary_phone': instance.secretaryPhone,
      'secretary_schedule_json': instance.secretaryScheduleJson,
      'prescription_message_template': instance.prescriptionMessageTemplate,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
