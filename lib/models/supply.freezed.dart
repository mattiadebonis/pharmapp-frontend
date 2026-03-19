// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supply.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Supply _$SupplyFromJson(Map<String, dynamic> json) {
  return _Supply.fromJson(json);
}

/// @nodoc
mixin _$Supply {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  double get pillsAtPurchase => throw _privateConstructorUsedError;
  double get currentPills => throw _privateConstructorUsedError;
  DateTime get purchaseDate => throw _privateConstructorUsedError;
  int get refillThresholdDays => throw _privateConstructorUsedError;
  int? get packageUnits => throw _privateConstructorUsedError;
  String? get packageLabel => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Supply to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Supply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyCopyWith<Supply> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyCopyWith<$Res> {
  factory $SupplyCopyWith(Supply value, $Res Function(Supply) then) =
      _$SupplyCopyWithImpl<$Res, Supply>;
  @useResult
  $Res call({
    String id,
    String medicationId,
    double pillsAtPurchase,
    double currentPills,
    DateTime purchaseDate,
    int refillThresholdDays,
    int? packageUnits,
    String? packageLabel,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$SupplyCopyWithImpl<$Res, $Val extends Supply>
    implements $SupplyCopyWith<$Res> {
  _$SupplyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Supply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? pillsAtPurchase = null,
    Object? currentPills = null,
    Object? purchaseDate = null,
    Object? refillThresholdDays = null,
    Object? packageUnits = freezed,
    Object? packageLabel = freezed,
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
            pillsAtPurchase: null == pillsAtPurchase
                ? _value.pillsAtPurchase
                : pillsAtPurchase // ignore: cast_nullable_to_non_nullable
                      as double,
            currentPills: null == currentPills
                ? _value.currentPills
                : currentPills // ignore: cast_nullable_to_non_nullable
                      as double,
            purchaseDate: null == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            refillThresholdDays: null == refillThresholdDays
                ? _value.refillThresholdDays
                : refillThresholdDays // ignore: cast_nullable_to_non_nullable
                      as int,
            packageUnits: freezed == packageUnits
                ? _value.packageUnits
                : packageUnits // ignore: cast_nullable_to_non_nullable
                      as int?,
            packageLabel: freezed == packageLabel
                ? _value.packageLabel
                : packageLabel // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SupplyImplCopyWith<$Res> implements $SupplyCopyWith<$Res> {
  factory _$$SupplyImplCopyWith(
    _$SupplyImpl value,
    $Res Function(_$SupplyImpl) then,
  ) = __$$SupplyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String medicationId,
    double pillsAtPurchase,
    double currentPills,
    DateTime purchaseDate,
    int refillThresholdDays,
    int? packageUnits,
    String? packageLabel,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$SupplyImplCopyWithImpl<$Res>
    extends _$SupplyCopyWithImpl<$Res, _$SupplyImpl>
    implements _$$SupplyImplCopyWith<$Res> {
  __$$SupplyImplCopyWithImpl(
    _$SupplyImpl _value,
    $Res Function(_$SupplyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Supply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? pillsAtPurchase = null,
    Object? currentPills = null,
    Object? purchaseDate = null,
    Object? refillThresholdDays = null,
    Object? packageUnits = freezed,
    Object? packageLabel = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$SupplyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        medicationId: null == medicationId
            ? _value.medicationId
            : medicationId // ignore: cast_nullable_to_non_nullable
                  as String,
        pillsAtPurchase: null == pillsAtPurchase
            ? _value.pillsAtPurchase
            : pillsAtPurchase // ignore: cast_nullable_to_non_nullable
                  as double,
        currentPills: null == currentPills
            ? _value.currentPills
            : currentPills // ignore: cast_nullable_to_non_nullable
                  as double,
        purchaseDate: null == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        refillThresholdDays: null == refillThresholdDays
            ? _value.refillThresholdDays
            : refillThresholdDays // ignore: cast_nullable_to_non_nullable
                  as int,
        packageUnits: freezed == packageUnits
            ? _value.packageUnits
            : packageUnits // ignore: cast_nullable_to_non_nullable
                  as int?,
        packageLabel: freezed == packageLabel
            ? _value.packageLabel
            : packageLabel // ignore: cast_nullable_to_non_nullable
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
class _$SupplyImpl extends _Supply {
  const _$SupplyImpl({
    required this.id,
    required this.medicationId,
    required this.pillsAtPurchase,
    required this.currentPills,
    required this.purchaseDate,
    this.refillThresholdDays = 7,
    this.packageUnits,
    this.packageLabel,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();

  factory _$SupplyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  final double pillsAtPurchase;
  @override
  final double currentPills;
  @override
  final DateTime purchaseDate;
  @override
  @JsonKey()
  final int refillThresholdDays;
  @override
  final int? packageUnits;
  @override
  final String? packageLabel;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Supply(id: $id, medicationId: $medicationId, pillsAtPurchase: $pillsAtPurchase, currentPills: $currentPills, purchaseDate: $purchaseDate, refillThresholdDays: $refillThresholdDays, packageUnits: $packageUnits, packageLabel: $packageLabel, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.pillsAtPurchase, pillsAtPurchase) ||
                other.pillsAtPurchase == pillsAtPurchase) &&
            (identical(other.currentPills, currentPills) ||
                other.currentPills == currentPills) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.refillThresholdDays, refillThresholdDays) ||
                other.refillThresholdDays == refillThresholdDays) &&
            (identical(other.packageUnits, packageUnits) ||
                other.packageUnits == packageUnits) &&
            (identical(other.packageLabel, packageLabel) ||
                other.packageLabel == packageLabel) &&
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
    pillsAtPurchase,
    currentPills,
    purchaseDate,
    refillThresholdDays,
    packageUnits,
    packageLabel,
    createdAt,
    updatedAt,
  );

  /// Create a copy of Supply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyImplCopyWith<_$SupplyImpl> get copyWith =>
      __$$SupplyImplCopyWithImpl<_$SupplyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyImplToJson(this);
  }
}

abstract class _Supply extends Supply {
  const factory _Supply({
    required final String id,
    required final String medicationId,
    required final double pillsAtPurchase,
    required final double currentPills,
    required final DateTime purchaseDate,
    final int refillThresholdDays,
    final int? packageUnits,
    final String? packageLabel,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$SupplyImpl;
  const _Supply._() : super._();

  factory _Supply.fromJson(Map<String, dynamic> json) = _$SupplyImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  double get pillsAtPurchase;
  @override
  double get currentPills;
  @override
  DateTime get purchaseDate;
  @override
  int get refillThresholdDays;
  @override
  int? get packageUnits;
  @override
  String? get packageLabel;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of Supply
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyImplCopyWith<_$SupplyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
