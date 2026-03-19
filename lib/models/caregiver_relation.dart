import 'package:freezed_annotation/freezed_annotation.dart';

part 'caregiver_relation.freezed.dart';
part 'caregiver_relation.g.dart';

@JsonEnum(valueField: 'name')
enum CaregiverStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('active')
  active,
  @JsonValue('revoked')
  revoked,
}

@freezed
class CaregiverRelation with _$CaregiverRelation {
  const factory CaregiverRelation({
    required String id,
    required String patientUserId,
    String? caregiverUserId,
    required String inviteCode,
    required DateTime inviteExpiresAt,
    @Default(CaregiverStatus.pending) CaregiverStatus status,
    @Default(['view', 'update_stock']) List<String> permissions,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CaregiverRelation;

  factory CaregiverRelation.fromJson(Map<String, dynamic> json) =>
      _$CaregiverRelationFromJson(json);
}
