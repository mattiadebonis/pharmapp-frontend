// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) {
  return _UserSettings.fromJson(json);
}

/// @nodoc
mixin _$UserSettings {
  String get userId => throw _privateConstructorUsedError;
  String get catalogCountry => throw _privateConstructorUsedError;
  int get defaultRefillThreshold => throw _privateConstructorUsedError;
  TrackingMode get defaultTrackingMode => throw _privateConstructorUsedError;
  int get defaultSnoozeMinutes => throw _privateConstructorUsedError;
  int get graceMinutes => throw _privateConstructorUsedError;
  bool get notifyCaregivers => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSettingsCopyWith<UserSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSettingsCopyWith<$Res> {
  factory $UserSettingsCopyWith(
    UserSettings value,
    $Res Function(UserSettings) then,
  ) = _$UserSettingsCopyWithImpl<$Res, UserSettings>;
  @useResult
  $Res call({
    String userId,
    String catalogCountry,
    int defaultRefillThreshold,
    TrackingMode defaultTrackingMode,
    int defaultSnoozeMinutes,
    int graceMinutes,
    bool notifyCaregivers,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$UserSettingsCopyWithImpl<$Res, $Val extends UserSettings>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? catalogCountry = null,
    Object? defaultRefillThreshold = null,
    Object? defaultTrackingMode = null,
    Object? defaultSnoozeMinutes = null,
    Object? graceMinutes = null,
    Object? notifyCaregivers = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            catalogCountry: null == catalogCountry
                ? _value.catalogCountry
                : catalogCountry // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultRefillThreshold: null == defaultRefillThreshold
                ? _value.defaultRefillThreshold
                : defaultRefillThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            defaultTrackingMode: null == defaultTrackingMode
                ? _value.defaultTrackingMode
                : defaultTrackingMode // ignore: cast_nullable_to_non_nullable
                      as TrackingMode,
            defaultSnoozeMinutes: null == defaultSnoozeMinutes
                ? _value.defaultSnoozeMinutes
                : defaultSnoozeMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            graceMinutes: null == graceMinutes
                ? _value.graceMinutes
                : graceMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            notifyCaregivers: null == notifyCaregivers
                ? _value.notifyCaregivers
                : notifyCaregivers // ignore: cast_nullable_to_non_nullable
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
abstract class _$$UserSettingsImplCopyWith<$Res>
    implements $UserSettingsCopyWith<$Res> {
  factory _$$UserSettingsImplCopyWith(
    _$UserSettingsImpl value,
    $Res Function(_$UserSettingsImpl) then,
  ) = __$$UserSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String catalogCountry,
    int defaultRefillThreshold,
    TrackingMode defaultTrackingMode,
    int defaultSnoozeMinutes,
    int graceMinutes,
    bool notifyCaregivers,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$UserSettingsImplCopyWithImpl<$Res>
    extends _$UserSettingsCopyWithImpl<$Res, _$UserSettingsImpl>
    implements _$$UserSettingsImplCopyWith<$Res> {
  __$$UserSettingsImplCopyWithImpl(
    _$UserSettingsImpl _value,
    $Res Function(_$UserSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? catalogCountry = null,
    Object? defaultRefillThreshold = null,
    Object? defaultTrackingMode = null,
    Object? defaultSnoozeMinutes = null,
    Object? graceMinutes = null,
    Object? notifyCaregivers = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$UserSettingsImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        catalogCountry: null == catalogCountry
            ? _value.catalogCountry
            : catalogCountry // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultRefillThreshold: null == defaultRefillThreshold
            ? _value.defaultRefillThreshold
            : defaultRefillThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        defaultTrackingMode: null == defaultTrackingMode
            ? _value.defaultTrackingMode
            : defaultTrackingMode // ignore: cast_nullable_to_non_nullable
                  as TrackingMode,
        defaultSnoozeMinutes: null == defaultSnoozeMinutes
            ? _value.defaultSnoozeMinutes
            : defaultSnoozeMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        graceMinutes: null == graceMinutes
            ? _value.graceMinutes
            : graceMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        notifyCaregivers: null == notifyCaregivers
            ? _value.notifyCaregivers
            : notifyCaregivers // ignore: cast_nullable_to_non_nullable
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
class _$UserSettingsImpl implements _UserSettings {
  const _$UserSettingsImpl({
    required this.userId,
    this.catalogCountry = 'it',
    this.defaultRefillThreshold = 7,
    this.defaultTrackingMode = TrackingMode.passive,
    this.defaultSnoozeMinutes = 10,
    this.graceMinutes = 120,
    this.notifyCaregivers = true,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$UserSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSettingsImplFromJson(json);

  @override
  final String userId;
  @override
  @JsonKey()
  final String catalogCountry;
  @override
  @JsonKey()
  final int defaultRefillThreshold;
  @override
  @JsonKey()
  final TrackingMode defaultTrackingMode;
  @override
  @JsonKey()
  final int defaultSnoozeMinutes;
  @override
  @JsonKey()
  final int graceMinutes;
  @override
  @JsonKey()
  final bool notifyCaregivers;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'UserSettings(userId: $userId, catalogCountry: $catalogCountry, defaultRefillThreshold: $defaultRefillThreshold, defaultTrackingMode: $defaultTrackingMode, defaultSnoozeMinutes: $defaultSnoozeMinutes, graceMinutes: $graceMinutes, notifyCaregivers: $notifyCaregivers, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSettingsImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.catalogCountry, catalogCountry) ||
                other.catalogCountry == catalogCountry) &&
            (identical(other.defaultRefillThreshold, defaultRefillThreshold) ||
                other.defaultRefillThreshold == defaultRefillThreshold) &&
            (identical(other.defaultTrackingMode, defaultTrackingMode) ||
                other.defaultTrackingMode == defaultTrackingMode) &&
            (identical(other.defaultSnoozeMinutes, defaultSnoozeMinutes) ||
                other.defaultSnoozeMinutes == defaultSnoozeMinutes) &&
            (identical(other.graceMinutes, graceMinutes) ||
                other.graceMinutes == graceMinutes) &&
            (identical(other.notifyCaregivers, notifyCaregivers) ||
                other.notifyCaregivers == notifyCaregivers) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    catalogCountry,
    defaultRefillThreshold,
    defaultTrackingMode,
    defaultSnoozeMinutes,
    graceMinutes,
    notifyCaregivers,
    createdAt,
    updatedAt,
  );

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      __$$UserSettingsImplCopyWithImpl<_$UserSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSettingsImplToJson(this);
  }
}

abstract class _UserSettings implements UserSettings {
  const factory _UserSettings({
    required final String userId,
    final String catalogCountry,
    final int defaultRefillThreshold,
    final TrackingMode defaultTrackingMode,
    final int defaultSnoozeMinutes,
    final int graceMinutes,
    final bool notifyCaregivers,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$UserSettingsImpl;

  factory _UserSettings.fromJson(Map<String, dynamic> json) =
      _$UserSettingsImpl.fromJson;

  @override
  String get userId;
  @override
  String get catalogCountry;
  @override
  int get defaultRefillThreshold;
  @override
  TrackingMode get defaultTrackingMode;
  @override
  int get defaultSnoozeMinutes;
  @override
  int get graceMinutes;
  @override
  bool get notifyCaregivers;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
