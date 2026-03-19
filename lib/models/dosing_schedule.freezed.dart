// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dosing_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DosingSchedule _$DosingScheduleFromJson(Map<String, dynamic> json) {
  return _DosingSchedule.fromJson(json);
}

/// @nodoc
mixin _$DosingSchedule {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  ScheduleType get scheduleType => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get times => throw _privateConstructorUsedError;
  double get pillsPerDose => throw _privateConstructorUsedError;
  int? get maxPerDay => throw _privateConstructorUsedError;
  int? get minIntervalHours => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  int? get cycleDays => throw _privateConstructorUsedError;
  DateTime? get cycleStartDate => throw _privateConstructorUsedError;
  List<Map<String, dynamic>>? get taperingSteps =>
      throw _privateConstructorUsedError;
  String? get rrule => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  Importance get importance => throw _privateConstructorUsedError;
  NotificationLevel get notificationLevel => throw _privateConstructorUsedError;
  int get snoozeMinutes => throw _privateConstructorUsedError;
  bool get notificationsSilenced => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this DosingSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DosingSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DosingScheduleCopyWith<DosingSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosingScheduleCopyWith<$Res> {
  factory $DosingScheduleCopyWith(
    DosingSchedule value,
    $Res Function(DosingSchedule) then,
  ) = _$DosingScheduleCopyWithImpl<$Res, DosingSchedule>;
  @useResult
  $Res call({
    String id,
    String medicationId,
    ScheduleType scheduleType,
    List<Map<String, dynamic>> times,
    double pillsPerDose,
    int? maxPerDay,
    int? minIntervalHours,
    String? condition,
    int? cycleDays,
    DateTime? cycleStartDate,
    List<Map<String, dynamic>>? taperingSteps,
    String? rrule,
    bool isActive,
    Importance importance,
    NotificationLevel notificationLevel,
    int snoozeMinutes,
    bool notificationsSilenced,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$DosingScheduleCopyWithImpl<$Res, $Val extends DosingSchedule>
    implements $DosingScheduleCopyWith<$Res> {
  _$DosingScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DosingSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? scheduleType = null,
    Object? times = null,
    Object? pillsPerDose = null,
    Object? maxPerDay = freezed,
    Object? minIntervalHours = freezed,
    Object? condition = freezed,
    Object? cycleDays = freezed,
    Object? cycleStartDate = freezed,
    Object? taperingSteps = freezed,
    Object? rrule = freezed,
    Object? isActive = null,
    Object? importance = null,
    Object? notificationLevel = null,
    Object? snoozeMinutes = null,
    Object? notificationsSilenced = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            medicationId: null == medicationId
                ? _value.medicationId
                : medicationId // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleType: null == scheduleType
                ? _value.scheduleType
                : scheduleType // ignore: cast_nullable_to_non_nullable
                      as ScheduleType,
            times: null == times
                ? _value.times
                : times // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>,
            pillsPerDose: null == pillsPerDose
                ? _value.pillsPerDose
                : pillsPerDose // ignore: cast_nullable_to_non_nullable
                      as double,
            maxPerDay: freezed == maxPerDay
                ? _value.maxPerDay
                : maxPerDay // ignore: cast_nullable_to_non_nullable
                      as int?,
            minIntervalHours: freezed == minIntervalHours
                ? _value.minIntervalHours
                : minIntervalHours // ignore: cast_nullable_to_non_nullable
                      as int?,
            condition: freezed == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String?,
            cycleDays: freezed == cycleDays
                ? _value.cycleDays
                : cycleDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            cycleStartDate: freezed == cycleStartDate
                ? _value.cycleStartDate
                : cycleStartDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            taperingSteps: freezed == taperingSteps
                ? _value.taperingSteps
                : taperingSteps // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>?,
            rrule: freezed == rrule
                ? _value.rrule
                : rrule // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            importance: null == importance
                ? _value.importance
                : importance // ignore: cast_nullable_to_non_nullable
                      as Importance,
            notificationLevel: null == notificationLevel
                ? _value.notificationLevel
                : notificationLevel // ignore: cast_nullable_to_non_nullable
                      as NotificationLevel,
            snoozeMinutes: null == snoozeMinutes
                ? _value.snoozeMinutes
                : snoozeMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            notificationsSilenced: null == notificationsSilenced
                ? _value.notificationsSilenced
                : notificationsSilenced // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DosingScheduleImplCopyWith<$Res>
    implements $DosingScheduleCopyWith<$Res> {
  factory _$$DosingScheduleImplCopyWith(
    _$DosingScheduleImpl value,
    $Res Function(_$DosingScheduleImpl) then,
  ) = __$$DosingScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String medicationId,
    ScheduleType scheduleType,
    List<Map<String, dynamic>> times,
    double pillsPerDose,
    int? maxPerDay,
    int? minIntervalHours,
    String? condition,
    int? cycleDays,
    DateTime? cycleStartDate,
    List<Map<String, dynamic>>? taperingSteps,
    String? rrule,
    bool isActive,
    Importance importance,
    NotificationLevel notificationLevel,
    int snoozeMinutes,
    bool notificationsSilenced,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$DosingScheduleImplCopyWithImpl<$Res>
    extends _$DosingScheduleCopyWithImpl<$Res, _$DosingScheduleImpl>
    implements _$$DosingScheduleImplCopyWith<$Res> {
  __$$DosingScheduleImplCopyWithImpl(
    _$DosingScheduleImpl _value,
    $Res Function(_$DosingScheduleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DosingSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? scheduleType = null,
    Object? times = null,
    Object? pillsPerDose = null,
    Object? maxPerDay = freezed,
    Object? minIntervalHours = freezed,
    Object? condition = freezed,
    Object? cycleDays = freezed,
    Object? cycleStartDate = freezed,
    Object? taperingSteps = freezed,
    Object? rrule = freezed,
    Object? isActive = null,
    Object? importance = null,
    Object? notificationLevel = null,
    Object? snoozeMinutes = null,
    Object? notificationsSilenced = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$DosingScheduleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        medicationId: null == medicationId
            ? _value.medicationId
            : medicationId // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleType: null == scheduleType
            ? _value.scheduleType
            : scheduleType // ignore: cast_nullable_to_non_nullable
                  as ScheduleType,
        times: null == times
            ? _value._times
            : times // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>,
        pillsPerDose: null == pillsPerDose
            ? _value.pillsPerDose
            : pillsPerDose // ignore: cast_nullable_to_non_nullable
                  as double,
        maxPerDay: freezed == maxPerDay
            ? _value.maxPerDay
            : maxPerDay // ignore: cast_nullable_to_non_nullable
                  as int?,
        minIntervalHours: freezed == minIntervalHours
            ? _value.minIntervalHours
            : minIntervalHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        condition: freezed == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        cycleDays: freezed == cycleDays
            ? _value.cycleDays
            : cycleDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        cycleStartDate: freezed == cycleStartDate
            ? _value.cycleStartDate
            : cycleStartDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        taperingSteps: freezed == taperingSteps
            ? _value._taperingSteps
            : taperingSteps // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>?,
        rrule: freezed == rrule
            ? _value.rrule
            : rrule // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        importance: null == importance
            ? _value.importance
            : importance // ignore: cast_nullable_to_non_nullable
                  as Importance,
        notificationLevel: null == notificationLevel
            ? _value.notificationLevel
            : notificationLevel // ignore: cast_nullable_to_non_nullable
                  as NotificationLevel,
        snoozeMinutes: null == snoozeMinutes
            ? _value.snoozeMinutes
            : snoozeMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        notificationsSilenced: null == notificationsSilenced
            ? _value.notificationsSilenced
            : notificationsSilenced // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DosingScheduleImpl implements _DosingSchedule {
  const _$DosingScheduleImpl({
    required this.id,
    required this.medicationId,
    this.scheduleType = ScheduleType.scheduled,
    final List<Map<String, dynamic>> times = const [],
    this.pillsPerDose = 1.0,
    this.maxPerDay,
    this.minIntervalHours,
    this.condition,
    this.cycleDays,
    this.cycleStartDate,
    final List<Map<String, dynamic>>? taperingSteps,
    this.rrule,
    this.isActive = true,
    this.importance = Importance.standard,
    this.notificationLevel = NotificationLevel.normal,
    this.snoozeMinutes = 10,
    this.notificationsSilenced = false,
    required this.createdAt,
    required this.updatedAt,
  }) : _times = times,
       _taperingSteps = taperingSteps;

  factory _$DosingScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosingScheduleImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  @JsonKey()
  final ScheduleType scheduleType;
  final List<Map<String, dynamic>> _times;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get times {
    if (_times is EqualUnmodifiableListView) return _times;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_times);
  }

  @override
  @JsonKey()
  final double pillsPerDose;
  @override
  final int? maxPerDay;
  @override
  final int? minIntervalHours;
  @override
  final String? condition;
  @override
  final int? cycleDays;
  @override
  final DateTime? cycleStartDate;
  final List<Map<String, dynamic>>? _taperingSteps;
  @override
  List<Map<String, dynamic>>? get taperingSteps {
    final value = _taperingSteps;
    if (value == null) return null;
    if (_taperingSteps is EqualUnmodifiableListView) return _taperingSteps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? rrule;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final Importance importance;
  @override
  @JsonKey()
  final NotificationLevel notificationLevel;
  @override
  @JsonKey()
  final int snoozeMinutes;
  @override
  @JsonKey()
  final bool notificationsSilenced;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'DosingSchedule(id: $id, medicationId: $medicationId, scheduleType: $scheduleType, times: $times, pillsPerDose: $pillsPerDose, maxPerDay: $maxPerDay, minIntervalHours: $minIntervalHours, condition: $condition, cycleDays: $cycleDays, cycleStartDate: $cycleStartDate, taperingSteps: $taperingSteps, rrule: $rrule, isActive: $isActive, importance: $importance, notificationLevel: $notificationLevel, snoozeMinutes: $snoozeMinutes, notificationsSilenced: $notificationsSilenced, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosingScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.scheduleType, scheduleType) ||
                other.scheduleType == scheduleType) &&
            const DeepCollectionEquality().equals(other._times, _times) &&
            (identical(other.pillsPerDose, pillsPerDose) ||
                other.pillsPerDose == pillsPerDose) &&
            (identical(other.maxPerDay, maxPerDay) ||
                other.maxPerDay == maxPerDay) &&
            (identical(other.minIntervalHours, minIntervalHours) ||
                other.minIntervalHours == minIntervalHours) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.cycleDays, cycleDays) ||
                other.cycleDays == cycleDays) &&
            (identical(other.cycleStartDate, cycleStartDate) ||
                other.cycleStartDate == cycleStartDate) &&
            const DeepCollectionEquality().equals(
              other._taperingSteps,
              _taperingSteps,
            ) &&
            (identical(other.rrule, rrule) || other.rrule == rrule) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.importance, importance) ||
                other.importance == importance) &&
            (identical(other.notificationLevel, notificationLevel) ||
                other.notificationLevel == notificationLevel) &&
            (identical(other.snoozeMinutes, snoozeMinutes) ||
                other.snoozeMinutes == snoozeMinutes) &&
            (identical(other.notificationsSilenced, notificationsSilenced) ||
                other.notificationsSilenced == notificationsSilenced) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    medicationId,
    scheduleType,
    const DeepCollectionEquality().hash(_times),
    pillsPerDose,
    maxPerDay,
    minIntervalHours,
    condition,
    cycleDays,
    cycleStartDate,
    const DeepCollectionEquality().hash(_taperingSteps),
    rrule,
    isActive,
    importance,
    notificationLevel,
    snoozeMinutes,
    notificationsSilenced,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of DosingSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DosingScheduleImplCopyWith<_$DosingScheduleImpl> get copyWith =>
      __$$DosingScheduleImplCopyWithImpl<_$DosingScheduleImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DosingScheduleImplToJson(this);
  }
}

abstract class _DosingSchedule implements DosingSchedule {
  const factory _DosingSchedule({
    required final String id,
    required final String medicationId,
    final ScheduleType scheduleType,
    final List<Map<String, dynamic>> times,
    final double pillsPerDose,
    final int? maxPerDay,
    final int? minIntervalHours,
    final String? condition,
    final int? cycleDays,
    final DateTime? cycleStartDate,
    final List<Map<String, dynamic>>? taperingSteps,
    final String? rrule,
    final bool isActive,
    final Importance importance,
    final NotificationLevel notificationLevel,
    final int snoozeMinutes,
    final bool notificationsSilenced,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$DosingScheduleImpl;

  factory _DosingSchedule.fromJson(Map<String, dynamic> json) =
      _$DosingScheduleImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  ScheduleType get scheduleType;
  @override
  List<Map<String, dynamic>> get times;
  @override
  double get pillsPerDose;
  @override
  int? get maxPerDay;
  @override
  int? get minIntervalHours;
  @override
  String? get condition;
  @override
  int? get cycleDays;
  @override
  DateTime? get cycleStartDate;
  @override
  List<Map<String, dynamic>>? get taperingSteps;
  @override
  String? get rrule;
  @override
  bool get isActive;
  @override
  Importance get importance;
  @override
  NotificationLevel get notificationLevel;
  @override
  int get snoozeMinutes;
  @override
  bool get notificationsSilenced;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of DosingSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DosingScheduleImplCopyWith<_$DosingScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
