import 'package:freezed_annotation/freezed_annotation.dart';

part 'doctor.freezed.dart';
part 'doctor.g.dart';

@freezed
class Doctor with _$Doctor {
  const factory Doctor({
    required String id,
    required String userId,
    required String name,
    String? surname,
    String? specialization,
    String? email,
    String? phone,
    String? address,
    Map<String, dynamic>? scheduleJson,
    String? secretaryName,
    String? secretaryEmail,
    String? secretaryPhone,
    Map<String, dynamic>? secretaryScheduleJson,
    String? prescriptionMessageTemplate,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Doctor;

  factory Doctor.fromJson(Map<String, dynamic> json) =>
      _$DoctorFromJson(json);
}
