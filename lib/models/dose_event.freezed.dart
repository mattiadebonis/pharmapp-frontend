// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dose_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DoseEvent _$DoseEventFromJson(Map<String, dynamic> json) {
  return _DoseEvent.fromJson(json);
}

/// @nodoc
mixin _$DoseEvent {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  String? get dosingScheduleId => throw _privateConstructorUsedError;
  String get profileId => throw _privateConstructorUsedError;
  DateTime get dueAt => throw _privateConstructorUsedError;
  DateTime? get takenAt => throw _privateConstructorUsedError;
  DoseEventStatus get status => throw _privateConstructorUsedError;
  int get snoozeCount => throw _privateConstructorUsedError;
  String? get actorUserId => throw _privateConstructorUsedError;
  String? get actorDeviceId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this DoseEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DoseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DoseEventCopyWith<DoseEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DoseEventCopyWith<$Res> {
  factory $DoseEventCopyWith(DoseEvent value, $Res Function(DoseEvent) then) =
      _$DoseEventCopyWithImpl<$Res, DoseEvent>;
  @useResult
  $Res call({
    String id,
    String medicationId,
    String? dosingScheduleId,
    String profileId,
    DateTime dueAt,
    DateTime? takenAt,
    DoseEventStatus status,
    int snoozeCount,
    String? actorUserId,
    String? actorDeviceId,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$DoseEventCopyWithImpl<$Res, $Val extends DoseEvent>
    implements $DoseEventCopyWith<$Res> {
  _$DoseEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DoseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? dosingScheduleId = freezed,
    Object? profileId = null,
    Object? dueAt = null,
    Object? takenAt = freezed,
    Object? status = null,
    Object? snoozeCount = null,
    Object? actorUserId = freezed,
    Object? actorDeviceId = freezed,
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
            dosingScheduleId: freezed == dosingScheduleId
                ? _value.dosingScheduleId
                : dosingScheduleId // ignore: cast_nullable_to_non_nullable
                      as String?,
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
            dueAt: null == dueAt
                ? _value.dueAt
                : dueAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            takenAt: freezed == takenAt
                ? _value.takenAt
                : takenAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as DoseEventStatus,
            snoozeCount: null == snoozeCount
                ? _value.snoozeCount
                : snoozeCount // ignore: cast_nullable_to_non_nullable
                      as int,
            actorUserId: freezed == actorUserId
                ? _value.actorUserId
                : actorUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            actorDeviceId: freezed == actorDeviceId
                ? _value.actorDeviceId
                : actorDeviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$DoseEventImplCopyWith<$Res>
    implements $DoseEventCopyWith<$Res> {
  factory _$$DoseEventImplCopyWith(
    _$DoseEventImpl value,
    $Res Function(_$DoseEventImpl) then,
  ) = __$$DoseEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String medicationId,
    String? dosingScheduleId,
    String profileId,
    DateTime dueAt,
    DateTime? takenAt,
    DoseEventStatus status,
    int snoozeCount,
    String? actorUserId,
    String? actorDeviceId,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$DoseEventImplCopyWithImpl<$Res>
    extends _$DoseEventCopyWithImpl<$Res, _$DoseEventImpl>
    implements _$$DoseEventImplCopyWith<$Res> {
  __$$DoseEventImplCopyWithImpl(
    _$DoseEventImpl _value,
    $Res Function(_$DoseEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DoseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? dosingScheduleId = freezed,
    Object? profileId = null,
    Object? dueAt = null,
    Object? takenAt = freezed,
    Object? status = null,
    Object? snoozeCount = null,
    Object? actorUserId = freezed,
    Object? actorDeviceId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$DoseEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        medicationId: null == medicationId
            ? _value.medicationId
            : medicationId // ignore: cast_nullable_to_non_nullable
                  as String,
        dosingScheduleId: freezed == dosingScheduleId
            ? _value.dosingScheduleId
            : dosingScheduleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
        dueAt: null == dueAt
            ? _value.dueAt
            : dueAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        takenAt: freezed == takenAt
            ? _value.takenAt
            : takenAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as DoseEventStatus,
        snoozeCount: null == snoozeCount
            ? _value.snoozeCount
            : snoozeCount // ignore: cast_nullable_to_non_nullable
                  as int,
        actorUserId: freezed == actorUserId
            ? _value.actorUserId
            : actorUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        actorDeviceId: freezed == actorDeviceId
            ? _value.actorDeviceId
            : actorDeviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$DoseEventImpl implements _DoseEvent {
  const _$DoseEventImpl({
    required this.id,
    required this.medicationId,
    this.dosingScheduleId,
    required this.profileId,
    required this.dueAt,
    this.takenAt,
    this.status = DoseEventStatus.pending,
    this.snoozeCount = 0,
    this.actorUserId,
    this.actorDeviceId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$DoseEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$DoseEventImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  final String? dosingScheduleId;
  @override
  final String profileId;
  @override
  final DateTime dueAt;
  @override
  final DateTime? takenAt;
  @override
  @JsonKey()
  final DoseEventStatus status;
  @override
  @JsonKey()
  final int snoozeCount;
  @override
  final String? actorUserId;
  @override
  final String? actorDeviceId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'DoseEvent(id: $id, medicationId: $medicationId, dosingScheduleId: $dosingScheduleId, profileId: $profileId, dueAt: $dueAt, takenAt: $takenAt, status: $status, snoozeCount: $snoozeCount, actorUserId: $actorUserId, actorDeviceId: $actorDeviceId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DoseEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.dosingScheduleId, dosingScheduleId) ||
                other.dosingScheduleId == dosingScheduleId) &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.dueAt, dueAt) || other.dueAt == dueAt) &&
            (identical(other.takenAt, takenAt) || other.takenAt == takenAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.snoozeCount, snoozeCount) ||
                other.snoozeCount == snoozeCount) &&
            (identical(other.actorUserId, actorUserId) ||
                other.actorUserId == actorUserId) &&
            (identical(other.actorDeviceId, actorDeviceId) ||
                other.actorDeviceId == actorDeviceId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    medicationId,
    dosingScheduleId,
    profileId,
    dueAt,
    takenAt,
    status,
    snoozeCount,
    actorUserId,
    actorDeviceId,
    createdAt,
    updatedAt,
  );

  /// Create a copy of DoseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DoseEventImplCopyWith<_$DoseEventImpl> get copyWith =>
      __$$DoseEventImplCopyWithImpl<_$DoseEventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DoseEventImplToJson(this);
  }
}

abstract class _DoseEvent implements DoseEvent {
  const factory _DoseEvent({
    required final String id,
    required final String medicationId,
    final String? dosingScheduleId,
    required final String profileId,
    required final DateTime dueAt,
    final DateTime? takenAt,
    final DoseEventStatus status,
    final int snoozeCount,
    final String? actorUserId,
    final String? actorDeviceId,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$DoseEventImpl;

  factory _DoseEvent.fromJson(Map<String, dynamic> json) =
      _$DoseEventImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  String? get dosingScheduleId;
  @override
  String get profileId;
  @override
  DateTime get dueAt;
  @override
  DateTime? get takenAt;
  @override
  DoseEventStatus get status;
  @override
  int get snoozeCount;
  @override
  String? get actorUserId;
  @override
  String? get actorDeviceId;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of DoseEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DoseEventImplCopyWith<_$DoseEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
