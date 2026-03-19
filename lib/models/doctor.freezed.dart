// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'doctor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Doctor _$DoctorFromJson(Map<String, dynamic> json) {
  return _Doctor.fromJson(json);
}

/// @nodoc
mixin _$Doctor {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get surname => throw _privateConstructorUsedError;
  String? get specialization => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  Map<String, dynamic>? get scheduleJson => throw _privateConstructorUsedError;
  String? get secretaryName => throw _privateConstructorUsedError;
  String? get secretaryEmail => throw _privateConstructorUsedError;
  String? get secretaryPhone => throw _privateConstructorUsedError;
  Map<String, dynamic>? get secretaryScheduleJson =>
      throw _privateConstructorUsedError;
  String? get prescriptionMessageTemplate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Doctor to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Doctor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DoctorCopyWith<Doctor> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DoctorCopyWith<$Res> {
  factory $DoctorCopyWith(Doctor value, $Res Function(Doctor) then) =
      _$DoctorCopyWithImpl<$Res, Doctor>;
  @useResult
  $Res call({
    String id,
    String userId,
    String name,
    String? surname,
    String? specialization,
    String? email,
    String? phone,
    String? address,
    Map<String, dynamic>? scheduleJson,
    String? secretaryName,
    String? secretaryEmail,
    String? secretaryPhone,
    Map<String, dynamic>? secretaryScheduleJson,
    String? prescriptionMessageTemplate,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$DoctorCopyWithImpl<$Res, $Val extends Doctor>
    implements $DoctorCopyWith<$Res> {
  _$DoctorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Doctor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? surname = freezed,
    Object? specialization = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? address = freezed,
    Object? scheduleJson = freezed,
    Object? secretaryName = freezed,
    Object? secretaryEmail = freezed,
    Object? secretaryPhone = freezed,
    Object? secretaryScheduleJson = freezed,
    Object? prescriptionMessageTemplate = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            surname: freezed == surname
                ? _value.surname
                : surname // ignore: cast_nullable_to_non_nullable
                      as String?,
            specialization: freezed == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduleJson: freezed == scheduleJson
                ? _value.scheduleJson
                : scheduleJson // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            secretaryName: freezed == secretaryName
                ? _value.secretaryName
                : secretaryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            secretaryEmail: freezed == secretaryEmail
                ? _value.secretaryEmail
                : secretaryEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            secretaryPhone: freezed == secretaryPhone
                ? _value.secretaryPhone
                : secretaryPhone // ignore: cast_nullable_to_non_nullable
                      as String?,
            secretaryScheduleJson: freezed == secretaryScheduleJson
                ? _value.secretaryScheduleJson
                : secretaryScheduleJson // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            prescriptionMessageTemplate: freezed == prescriptionMessageTemplate
                ? _value.prescriptionMessageTemplate
                : prescriptionMessageTemplate // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DoctorImplCopyWith<$Res> implements $DoctorCopyWith<$Res> {
  factory _$$DoctorImplCopyWith(
    _$DoctorImpl value,
    $Res Function(_$DoctorImpl) then,
  ) = __$$DoctorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String name,
    String? surname,
    String? specialization,
    String? email,
    String? phone,
    String? address,
    Map<String, dynamic>? scheduleJson,
    String? secretaryName,
    String? secretaryEmail,
    String? secretaryPhone,
    Map<String, dynamic>? secretaryScheduleJson,
    String? prescriptionMessageTemplate,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$DoctorImplCopyWithImpl<$Res>
    extends _$DoctorCopyWithImpl<$Res, _$DoctorImpl>
    implements _$$DoctorImplCopyWith<$Res> {
  __$$DoctorImplCopyWithImpl(
    _$DoctorImpl _value,
    $Res Function(_$DoctorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Doctor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? surname = freezed,
    Object? specialization = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? address = freezed,
    Object? scheduleJson = freezed,
    Object? secretaryName = freezed,
    Object? secretaryEmail = freezed,
    Object? secretaryPhone = freezed,
    Object? secretaryScheduleJson = freezed,
    Object? prescriptionMessageTemplate = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$DoctorImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        surname: freezed == surname
            ? _value.surname
            : surname // ignore: cast_nullable_to_non_nullable
                  as String?,
        specialization: freezed == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduleJson: freezed == scheduleJson
            ? _value._scheduleJson
            : scheduleJson // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        secretaryName: freezed == secretaryName
            ? _value.secretaryName
            : secretaryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        secretaryEmail: freezed == secretaryEmail
            ? _value.secretaryEmail
            : secretaryEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        secretaryPhone: freezed == secretaryPhone
            ? _value.secretaryPhone
            : secretaryPhone // ignore: cast_nullable_to_non_nullable
                  as String?,
        secretaryScheduleJson: freezed == secretaryScheduleJson
            ? _value._secretaryScheduleJson
            : secretaryScheduleJson // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        prescriptionMessageTemplate: freezed == prescriptionMessageTemplate
            ? _value.prescriptionMessageTemplate
            : prescriptionMessageTemplate // ignore: cast_nullable_to_non_nullable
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
class _$DoctorImpl implements _Doctor {
  const _$DoctorImpl({
    required this.id,
    required this.userId,
    required this.name,
    this.surname,
    this.specialization,
    this.email,
    this.phone,
    this.address,
    final Map<String, dynamic>? scheduleJson,
    this.secretaryName,
    this.secretaryEmail,
    this.secretaryPhone,
    final Map<String, dynamic>? secretaryScheduleJson,
    this.prescriptionMessageTemplate,
    required this.createdAt,
    required this.updatedAt,
  }) : _scheduleJson = scheduleJson,
       _secretaryScheduleJson = secretaryScheduleJson;

  factory _$DoctorImpl.fromJson(Map<String, dynamic> json) =>
      _$$DoctorImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;
  @override
  final String? surname;
  @override
  final String? specialization;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? address;
  final Map<String, dynamic>? _scheduleJson;
  @override
  Map<String, dynamic>? get scheduleJson {
    final value = _scheduleJson;
    if (value == null) return null;
    if (_scheduleJson is EqualUnmodifiableMapView) return _scheduleJson;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? secretaryName;
  @override
  final String? secretaryEmail;
  @override
  final String? secretaryPhone;
  final Map<String, dynamic>? _secretaryScheduleJson;
  @override
  Map<String, dynamic>? get secretaryScheduleJson {
    final value = _secretaryScheduleJson;
    if (value == null) return null;
    if (_secretaryScheduleJson is EqualUnmodifiableMapView)
      return _secretaryScheduleJson;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? prescriptionMessageTemplate;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Doctor(id: $id, userId: $userId, name: $name, surname: $surname, specialization: $specialization, email: $email, phone: $phone, address: $address, scheduleJson: $scheduleJson, secretaryName: $secretaryName, secretaryEmail: $secretaryEmail, secretaryPhone: $secretaryPhone, secretaryScheduleJson: $secretaryScheduleJson, prescriptionMessageTemplate: $prescriptionMessageTemplate, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DoctorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.surname, surname) || other.surname == surname) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.address, address) || other.address == address) &&
            const DeepCollectionEquality().equals(
              other._scheduleJson,
              _scheduleJson,
            ) &&
            (identical(other.secretaryName, secretaryName) ||
                other.secretaryName == secretaryName) &&
            (identical(other.secretaryEmail, secretaryEmail) ||
                other.secretaryEmail == secretaryEmail) &&
            (identical(other.secretaryPhone, secretaryPhone) ||
                other.secretaryPhone == secretaryPhone) &&
            const DeepCollectionEquality().equals(
              other._secretaryScheduleJson,
              _secretaryScheduleJson,
            ) &&
            (identical(
                  other.prescriptionMessageTemplate,
                  prescriptionMessageTemplate,
                ) ||
                other.prescriptionMessageTemplate ==
                    prescriptionMessageTemplate) &&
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
    userId,
    name,
    surname,
    specialization,
    email,
    phone,
    address,
    const DeepCollectionEquality().hash(_scheduleJson),
    secretaryName,
    secretaryEmail,
    secretaryPhone,
    const DeepCollectionEquality().hash(_secretaryScheduleJson),
    prescriptionMessageTemplate,
    createdAt,
    updatedAt,
  );

  /// Create a copy of Doctor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DoctorImplCopyWith<_$DoctorImpl> get copyWith =>
      __$$DoctorImplCopyWithImpl<_$DoctorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DoctorImplToJson(this);
  }
}

abstract class _Doctor implements Doctor {
  const factory _Doctor({
    required final String id,
    required final String userId,
    required final String name,
    final String? surname,
    final String? specialization,
    final String? email,
    final String? phone,
    final String? address,
    final Map<String, dynamic>? scheduleJson,
    final String? secretaryName,
    final String? secretaryEmail,
    final String? secretaryPhone,
    final Map<String, dynamic>? secretaryScheduleJson,
    final String? prescriptionMessageTemplate,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$DoctorImpl;

  factory _Doctor.fromJson(Map<String, dynamic> json) = _$DoctorImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;
  @override
  String? get surname;
  @override
  String? get specialization;
  @override
  String? get email;
  @override
  String? get phone;
  @override
  String? get address;
  @override
  Map<String, dynamic>? get scheduleJson;
  @override
  String? get secretaryName;
  @override
  String? get secretaryEmail;
  @override
  String? get secretaryPhone;
  @override
  Map<String, dynamic>? get secretaryScheduleJson;
  @override
  String? get prescriptionMessageTemplate;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of Doctor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DoctorImplCopyWith<_$DoctorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
