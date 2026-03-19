import 'package:freezed_annotation/freezed_annotation.dart';

import 'dosing_schedule.dart';
import 'supply.dart';
import 'prescription.dart';

part 'medication.freezed.dart';
part 'medication.g.dart';

@JsonEnum(valueField: 'name')
enum MedicationCategory {
  @JsonValue('farmaco')
  farmaco,
  @JsonValue('otc')
  otc,
  @JsonValue('integratore')
  integratore,
}

@JsonEnum(valueField: 'name')
enum TrackingMode {
  @JsonValue('passive')
  passive,
  @JsonValue('active')
  active,
}

@freezed
class Medication with _$Medication {
  const factory Medication({
    required String id,
    required String profileId,
    String? catalogProductKey,
    String? catalogCountry,
    required String name,
    String? principle,
    String? color,
    @Default(MedicationCategory.farmaco) MedicationCategory category,
    @Default(TrackingMode.passive) TrackingMode trackingMode,
    @Default(false) bool requiresPrescription,
    @Default(false) bool isPaused,
    @Default(false) bool isArchived,
    @Default(false) bool sharedWithCaregiver,
    String? imageUrl,
    String? notes,
    Map<String, dynamic>? catalogSnapshot,
    required DateTime createdAt,
    required DateTime updatedAt,
    // Inline details (from MedicationWithDetails)
    @Default([]) List<DosingSchedule> schedules,
    Supply? supply,
    @Default([]) List<Prescription> prescriptions,
  }) = _Medication;

  factory Medication.fromJson(Map<String, dynamic> json) =>
      _$MedicationFromJson(json);
}
