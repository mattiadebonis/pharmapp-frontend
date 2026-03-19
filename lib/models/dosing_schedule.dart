import 'package:freezed_annotation/freezed_annotation.dart';

part 'dosing_schedule.freezed.dart';
part 'dosing_schedule.g.dart';

@JsonEnum(valueField: 'name')
enum ScheduleType {
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('as_needed')
  asNeeded,
  @JsonValue('cycle')
  cycle,
  @JsonValue('tapering')
  tapering,
}

@JsonEnum(valueField: 'name')
enum Importance {
  @JsonValue('vital')
  vital,
  @JsonValue('essential')
  essential,
  @JsonValue('standard')
  standard,
}

@JsonEnum(valueField: 'name')
enum NotificationLevel {
  @JsonValue('normal')
  normal,
  @JsonValue('alarm')
  alarm,
}

@freezed
class DosingSchedule with _$DosingSchedule {
  const factory DosingSchedule({
    required String id,
    required String medicationId,
    @Default(ScheduleType.scheduled) ScheduleType scheduleType,
    @Default([]) List<Map<String, dynamic>> times,
    @Default(1.0) double pillsPerDose,
    int? maxPerDay,
    int? minIntervalHours,
    String? condition,
    int? cycleDays,
    DateTime? cycleStartDate,
    List<Map<String, dynamic>>? taperingSteps,
    String? rrule,
    @Default(true) bool isActive,
    @Default(Importance.standard) Importance importance,
    @Default(NotificationLevel.normal) NotificationLevel notificationLevel,
    @Default(10) int snoozeMinutes,
    @Default(false) bool notificationsSilenced,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DosingSchedule;

  factory DosingSchedule.fromJson(Map<String, dynamic> json) =>
      _$DosingScheduleFromJson(json);
}
