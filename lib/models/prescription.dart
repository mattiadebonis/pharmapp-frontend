import 'package:freezed_annotation/freezed_annotation.dart';

part 'prescription.freezed.dart';
part 'prescription.g.dart';

@JsonEnum(valueField: 'name')
enum PrescriptionType {
  @JsonValue('ricetta_rossa')
  ricettaRossa,
  @JsonValue('ricetta_bianca')
  ricettaBianca,
  @JsonValue('specialist')
  specialist,
}

@freezed
class Prescription with _$Prescription {
  const factory Prescription({
    required String id,
    required String medicationId,
    String? doctorId,
    @Default(PrescriptionType.ricettaRossa) PrescriptionType prescriptionType,
    required DateTime issuedDate,
    required DateTime expiryDate,
    @Default(1) int totalPackages,
    @Default(1) int remainingPackages,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Prescription;

  factory Prescription.fromJson(Map<String, dynamic> json) =>
      _$PrescriptionFromJson(json);
}
