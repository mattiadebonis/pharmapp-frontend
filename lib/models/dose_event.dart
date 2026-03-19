import 'package:freezed_annotation/freezed_annotation.dart';

part 'dose_event.freezed.dart';
part 'dose_event.g.dart';

@JsonEnum(valueField: 'name')
enum DoseEventStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('taken')
  taken,
  @JsonValue('missed')
  missed,
  @JsonValue('skipped')
  skipped,
  @JsonValue('snoozed')
  snoozed,
}

@freezed
class DoseEvent with _$DoseEvent {
  const factory DoseEvent({
    required String id,
    required String medicationId,
    String? dosingScheduleId,
    required String profileId,
    required DateTime dueAt,
    DateTime? takenAt,
    @Default(DoseEventStatus.pending) DoseEventStatus status,
    @Default(0) int snoozeCount,
    String? actorUserId,
    String? actorDeviceId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DoseEvent;

  factory DoseEvent.fromJson(Map<String, dynamic> json) =>
      _$DoseEventFromJson(json);
}
