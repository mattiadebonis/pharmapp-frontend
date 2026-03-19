// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prescription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Prescription _$PrescriptionFromJson(Map<String, dynamic> json) {
  return _Prescription.fromJson(json);
}

/// @nodoc
mixin _$Prescription {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  String? get doctorId => throw _privateConstructorUsedError;
  PrescriptionType get prescriptionType => throw _privateConstructorUsedError;
  DateTime get issuedDate => throw _privateConstructorUsedError;
  DateTime get expiryDate => throw _privateConstructorUsedError;
  int get totalPackages => throw _privateConstructorUsedError;
  int get remainingPackages => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Prescription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Prescription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrescriptionCopyWith<Prescription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrescriptionCopyWith<$Res> {
  factory $PrescriptionCopyWith(
    Prescription value,
    $Res Function(Prescription) then,
  ) = _$PrescriptionCopyWithImpl<$Res, Prescription>;
  @useResult
  $Res call({
    String id,
    String medicationId,
    String? doctorId,
    PrescriptionType prescriptionType,
    DateTime issuedDate,
    DateTime expiryDate,
    int totalPackages,
    int remainingPackages,
    String? notes,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$PrescriptionCopyWithImpl<$Res, $Val extends Prescription>
    implements $PrescriptionCopyWith<$Res> {
  _$PrescriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Prescription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? doctorId = freezed,
    Object? prescriptionType = null,
    Object? issuedDate = null,
    Object? expiryDate = null,
    Object? totalPackages = null,
    Object? remainingPackages = null,
    Object? notes = freezed,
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
            doctorId: freezed == doctorId
                ? _value.doctorId
                : doctorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            prescriptionType: null == prescriptionType
                ? _value.prescriptionType
                : prescriptionType // ignore: cast_nullable_to_non_nullable
                      as PrescriptionType,
            issuedDate: null == issuedDate
                ? _value.issuedDate
                : issuedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            expiryDate: null == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            totalPackages: null == totalPackages
                ? _value.totalPackages
                : totalPackages // ignore: cast_nullable_to_non_nullable
                      as int,
            remainingPackages: null == remainingPackages
                ? _value.remainingPackages
                : remainingPackages // ignore: cast_nullable_to_non_nullable
                      as int,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PrescriptionImplCopyWith<$Res>
    implements $PrescriptionCopyWith<$Res> {
  factory _$$PrescriptionImplCopyWith(
    _$PrescriptionImpl value,
    $Res Function(_$PrescriptionImpl) then,
  ) = __$$PrescriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String medicationId,
    String? doctorId,
    PrescriptionType prescriptionType,
    DateTime issuedDate,
    DateTime expiryDate,
    int totalPackages,
    int remainingPackages,
    String? notes,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$PrescriptionImplCopyWithImpl<$Res>
    extends _$PrescriptionCopyWithImpl<$Res, _$PrescriptionImpl>
    implements _$$PrescriptionImplCopyWith<$Res> {
  __$$PrescriptionImplCopyWithImpl(
    _$PrescriptionImpl _value,
    $Res Function(_$PrescriptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Prescription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? doctorId = freezed,
    Object? prescriptionType = null,
    Object? issuedDate = null,
    Object? expiryDate = null,
    Object? totalPackages = null,
    Object? remainingPackages = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$PrescriptionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        medicationId: null == medicationId
            ? _value.medicationId
            : medicationId // ignore: cast_nullable_to_non_nullable
                  as String,
        doctorId: freezed == doctorId
            ? _value.doctorId
            : doctorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        prescriptionType: null == prescriptionType
            ? _value.prescriptionType
            : prescriptionType // ignore: cast_nullable_to_non_nullable
                  as PrescriptionType,
        issuedDate: null == issuedDate
            ? _value.issuedDate
            : issuedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        expiryDate: null == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        totalPackages: null == totalPackages
            ? _value.totalPackages
            : totalPackages // ignore: cast_nullable_to_non_nullable
                  as int,
        remainingPackages: null == remainingPackages
            ? _value.remainingPackages
            : remainingPackages // ignore: cast_nullable_to_non_nullable
                  as int,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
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
class _$PrescriptionImpl implements _Prescription {
  const _$PrescriptionImpl({
    required this.id,
    required this.medicationId,
    this.doctorId,
    this.prescriptionType = PrescriptionType.ricettaRossa,
    required this.issuedDate,
    required this.expiryDate,
    this.totalPackages = 1,
    this.remainingPackages = 1,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$PrescriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrescriptionImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  final String? doctorId;
  @override
  @JsonKey()
  final PrescriptionType prescriptionType;
  @override
  final DateTime issuedDate;
  @override
  final DateTime expiryDate;
  @override
  @JsonKey()
  final int totalPackages;
  @override
  @JsonKey()
  final int remainingPackages;
  @override
  final String? notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Prescription(id: $id, medicationId: $medicationId, doctorId: $doctorId, prescriptionType: $prescriptionType, issuedDate: $issuedDate, expiryDate: $expiryDate, totalPackages: $totalPackages, remainingPackages: $remainingPackages, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrescriptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.doctorId, doctorId) ||
                other.doctorId == doctorId) &&
            (identical(other.prescriptionType, prescriptionType) ||
                other.prescriptionType == prescriptionType) &&
            (identical(other.issuedDate, issuedDate) ||
                other.issuedDate == issuedDate) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.totalPackages, totalPackages) ||
                other.totalPackages == totalPackages) &&
            (identical(other.remainingPackages, remainingPackages) ||
                other.remainingPackages == remainingPackages) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
    doctorId,
    prescriptionType,
    issuedDate,
    expiryDate,
    totalPackages,
    remainingPackages,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of Prescription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrescriptionImplCopyWith<_$PrescriptionImpl> get copyWith =>
      __$$PrescriptionImplCopyWithImpl<_$PrescriptionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrescriptionImplToJson(this);
  }
}

abstract class _Prescription implements Prescription {
  const factory _Prescription({
    required final String id,
    required final String medicationId,
    final String? doctorId,
    final PrescriptionType prescriptionType,
    required final DateTime issuedDate,
    required final DateTime expiryDate,
    final int totalPackages,
    final int remainingPackages,
    final String? notes,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$PrescriptionImpl;

  factory _Prescription.fromJson(Map<String, dynamic> json) =
      _$PrescriptionImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  String? get doctorId;
  @override
  PrescriptionType get prescriptionType;
  @override
  DateTime get issuedDate;
  @override
  DateTime get expiryDate;
  @override
  int get totalPackages;
  @override
  int get remainingPackages;
  @override
  String? get notes;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of Prescription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrescriptionImplCopyWith<_$PrescriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
