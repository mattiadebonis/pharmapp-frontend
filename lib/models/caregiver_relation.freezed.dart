// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'caregiver_relation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CaregiverRelation _$CaregiverRelationFromJson(Map<String, dynamic> json) {
  return _CaregiverRelation.fromJson(json);
}

/// @nodoc
mixin _$CaregiverRelation {
  String get id => throw _privateConstructorUsedError;
  String get patientUserId => throw _privateConstructorUsedError;
  String? get caregiverUserId => throw _privateConstructorUsedError;
  String get inviteCode => throw _privateConstructorUsedError;
  DateTime get inviteExpiresAt => throw _privateConstructorUsedError;
  CaregiverStatus get status => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CaregiverRelation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CaregiverRelation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaregiverRelationCopyWith<CaregiverRelation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaregiverRelationCopyWith<$Res> {
  factory $CaregiverRelationCopyWith(
    CaregiverRelation value,
    $Res Function(CaregiverRelation) then,
  ) = _$CaregiverRelationCopyWithImpl<$Res, CaregiverRelation>;
  @useResult
  $Res call({
    String id,
    String patientUserId,
    String? caregiverUserId,
    String inviteCode,
    DateTime inviteExpiresAt,
    CaregiverStatus status,
    List<String> permissions,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$CaregiverRelationCopyWithImpl<$Res, $Val extends CaregiverRelation>
    implements $CaregiverRelationCopyWith<$Res> {
  _$CaregiverRelationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CaregiverRelation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? patientUserId = null,
    Object? caregiverUserId = freezed,
    Object? inviteCode = null,
    Object? inviteExpiresAt = null,
    Object? status = null,
    Object? permissions = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            patientUserId: null == patientUserId
                ? _value.patientUserId
                : patientUserId // ignore: cast_nullable_to_non_nullable
                      as String,
            caregiverUserId: freezed == caregiverUserId
                ? _value.caregiverUserId
                : caregiverUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            inviteCode: null == inviteCode
                ? _value.inviteCode
                : inviteCode // ignore: cast_nullable_to_non_nullable
                      as String,
            inviteExpiresAt: null == inviteExpiresAt
                ? _value.inviteExpiresAt
                : inviteExpiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as CaregiverStatus,
            permissions: null == permissions
                ? _value.permissions
                : permissions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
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
abstract class _$$CaregiverRelationImplCopyWith<$Res>
    implements $CaregiverRelationCopyWith<$Res> {
  factory _$$CaregiverRelationImplCopyWith(
    _$CaregiverRelationImpl value,
    $Res Function(_$CaregiverRelationImpl) then,
  ) = __$$CaregiverRelationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String patientUserId,
    String? caregiverUserId,
    String inviteCode,
    DateTime inviteExpiresAt,
    CaregiverStatus status,
    List<String> permissions,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$CaregiverRelationImplCopyWithImpl<$Res>
    extends _$CaregiverRelationCopyWithImpl<$Res, _$CaregiverRelationImpl>
    implements _$$CaregiverRelationImplCopyWith<$Res> {
  __$$CaregiverRelationImplCopyWithImpl(
    _$CaregiverRelationImpl _value,
    $Res Function(_$CaregiverRelationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CaregiverRelation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? patientUserId = null,
    Object? caregiverUserId = freezed,
    Object? inviteCode = null,
    Object? inviteExpiresAt = null,
    Object? status = null,
    Object? permissions = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$CaregiverRelationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        patientUserId: null == patientUserId
            ? _value.patientUserId
            : patientUserId // ignore: cast_nullable_to_non_nullable
                  as String,
        caregiverUserId: freezed == caregiverUserId
            ? _value.caregiverUserId
            : caregiverUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        inviteCode: null == inviteCode
            ? _value.inviteCode
            : inviteCode // ignore: cast_nullable_to_non_nullable
                  as String,
        inviteExpiresAt: null == inviteExpiresAt
            ? _value.inviteExpiresAt
            : inviteExpiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as CaregiverStatus,
        permissions: null == permissions
            ? _value._permissions
            : permissions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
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
class _$CaregiverRelationImpl implements _CaregiverRelation {
  const _$CaregiverRelationImpl({
    required this.id,
    required this.patientUserId,
    this.caregiverUserId,
    required this.inviteCode,
    required this.inviteExpiresAt,
    this.status = CaregiverStatus.pending,
    final List<String> permissions = const ['view', 'update_stock'],
    required this.createdAt,
    required this.updatedAt,
  }) : _permissions = permissions;

  factory _$CaregiverRelationImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaregiverRelationImplFromJson(json);

  @override
  final String id;
  @override
  final String patientUserId;
  @override
  final String? caregiverUserId;
  @override
  final String inviteCode;
  @override
  final DateTime inviteExpiresAt;
  @override
  @JsonKey()
  final CaregiverStatus status;
  final List<String> _permissions;
  @override
  @JsonKey()
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'CaregiverRelation(id: $id, patientUserId: $patientUserId, caregiverUserId: $caregiverUserId, inviteCode: $inviteCode, inviteExpiresAt: $inviteExpiresAt, status: $status, permissions: $permissions, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaregiverRelationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientUserId, patientUserId) ||
                other.patientUserId == patientUserId) &&
            (identical(other.caregiverUserId, caregiverUserId) ||
                other.caregiverUserId == caregiverUserId) &&
            (identical(other.inviteCode, inviteCode) ||
                other.inviteCode == inviteCode) &&
            (identical(other.inviteExpiresAt, inviteExpiresAt) ||
                other.inviteExpiresAt == inviteExpiresAt) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other._permissions,
              _permissions,
            ) &&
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
    patientUserId,
    caregiverUserId,
    inviteCode,
    inviteExpiresAt,
    status,
    const DeepCollectionEquality().hash(_permissions),
    createdAt,
    updatedAt,
  );

  /// Create a copy of CaregiverRelation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaregiverRelationImplCopyWith<_$CaregiverRelationImpl> get copyWith =>
      __$$CaregiverRelationImplCopyWithImpl<_$CaregiverRelationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CaregiverRelationImplToJson(this);
  }
}

abstract class _CaregiverRelation implements CaregiverRelation {
  const factory _CaregiverRelation({
    required final String id,
    required final String patientUserId,
    final String? caregiverUserId,
    required final String inviteCode,
    required final DateTime inviteExpiresAt,
    final CaregiverStatus status,
    final List<String> permissions,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$CaregiverRelationImpl;

  factory _CaregiverRelation.fromJson(Map<String, dynamic> json) =
      _$CaregiverRelationImpl.fromJson;

  @override
  String get id;
  @override
  String get patientUserId;
  @override
  String? get caregiverUserId;
  @override
  String get inviteCode;
  @override
  DateTime get inviteExpiresAt;
  @override
  CaregiverStatus get status;
  @override
  List<String> get permissions;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of CaregiverRelation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaregiverRelationImplCopyWith<_$CaregiverRelationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
