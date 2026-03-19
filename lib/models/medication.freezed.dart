// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Medication _$MedicationFromJson(Map<String, dynamic> json) {
  return _Medication.fromJson(json);
}

/// @nodoc
mixin _$Medication {
  String get id => throw _privateConstructorUsedError;
  String get profileId => throw _privateConstructorUsedError;
  String? get catalogProductKey => throw _privateConstructorUsedError;
  String? get catalogCountry => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get principle => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  MedicationCategory get category => throw _privateConstructorUsedError;
  TrackingMode get trackingMode => throw _privateConstructorUsedError;
  bool get requiresPrescription => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;
  bool get isArchived => throw _privateConstructorUsedError;
  bool get sharedWithCaregiver => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  Map<String, dynamic>? get catalogSnapshot =>
      throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt =>
      throw _privateConstructorUsedError; // Inline details (from MedicationWithDetails)
  List<DosingSchedule> get schedules => throw _privateConstructorUsedError;
  Supply? get supply => throw _privateConstructorUsedError;
  List<Prescription> get prescriptions => throw _privateConstructorUsedError;

  /// Serializes this Medication to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MedicationCopyWith<Medication> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationCopyWith<$Res> {
  factory $MedicationCopyWith(
    Medication value,
    $Res Function(Medication) then,
  ) = _$MedicationCopyWithImpl<$Res, Medication>;
  @useResult
  $Res call({
    String id,
    String profileId,
    String? catalogProductKey,
    String? catalogCountry,
    String name,
    String? principle,
    String? color,
    MedicationCategory category,
    TrackingMode trackingMode,
    bool requiresPrescription,
    bool isPaused,
    bool isArchived,
    bool sharedWithCaregiver,
    String? imageUrl,
    String? notes,
    Map<String, dynamic>? catalogSnapshot,
    DateTime createdAt,
    DateTime updatedAt,
    List<DosingSchedule> schedules,
    Supply? supply,
    List<Prescription> prescriptions,
  });

  $SupplyCopyWith<$Res>? get supply;
}

/// @nodoc
class _$MedicationCopyWithImpl<$Res, $Val extends Medication>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profileId = null,
    Object? catalogProductKey = freezed,
    Object? catalogCountry = freezed,
    Object? name = null,
    Object? principle = freezed,
    Object? color = freezed,
    Object? category = null,
    Object? trackingMode = null,
    Object? requiresPrescription = null,
    Object? isPaused = null,
    Object? isArchived = null,
    Object? sharedWithCaregiver = null,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? catalogSnapshot = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? schedules = null,
    Object? supply = freezed,
    Object? prescriptions = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
            catalogProductKey: freezed == catalogProductKey
                ? _value.catalogProductKey
                : catalogProductKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            catalogCountry: freezed == catalogCountry
                ? _value.catalogCountry
                : catalogCountry // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            principle: freezed == principle
                ? _value.principle
                : principle // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as MedicationCategory,
            trackingMode: null == trackingMode
                ? _value.trackingMode
                : trackingMode // ignore: cast_nullable_to_non_nullable
                      as TrackingMode,
            requiresPrescription: null == requiresPrescription
                ? _value.requiresPrescription
                : requiresPrescription // ignore: cast_nullable_to_non_nullable
                      as bool,
            isPaused: null == isPaused
                ? _value.isPaused
                : isPaused // ignore: cast_nullable_to_non_nullable
                      as bool,
            isArchived: null == isArchived
                ? _value.isArchived
                : isArchived // ignore: cast_nullable_to_non_nullable
                      as bool,
            sharedWithCaregiver: null == sharedWithCaregiver
                ? _value.sharedWithCaregiver
                : sharedWithCaregiver // ignore: cast_nullable_to_non_nullable
                      as bool,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            catalogSnapshot: freezed == catalogSnapshot
                ? _value.catalogSnapshot
                : catalogSnapshot // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            schedules: null == schedules
                ? _value.schedules
                : schedules // ignore: cast_nullable_to_non_nullable
                      as List<DosingSchedule>,
            supply: freezed == supply
                ? _value.supply
                : supply // ignore: cast_nullable_to_non_nullable
                      as Supply?,
            prescriptions: null == prescriptions
                ? _value.prescriptions
                : prescriptions // ignore: cast_nullable_to_non_nullable
                      as List<Prescription>,
          )
          as $Val,
    );
  }

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplyCopyWith<$Res>? get supply {
    if (_value.supply == null) {
      return null;
    }

    return $SupplyCopyWith<$Res>(_value.supply!, (value) {
      return _then(_value.copyWith(supply: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MedicationImplCopyWith<$Res>
    implements $MedicationCopyWith<$Res> {
  factory _$$MedicationImplCopyWith(
    _$MedicationImpl value,
    $Res Function(_$MedicationImpl) then,
  ) = __$$MedicationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String profileId,
    String? catalogProductKey,
    String? catalogCountry,
    String name,
    String? principle,
    String? color,
    MedicationCategory category,
    TrackingMode trackingMode,
    bool requiresPrescription,
    bool isPaused,
    bool isArchived,
    bool sharedWithCaregiver,
    String? imageUrl,
    String? notes,
    Map<String, dynamic>? catalogSnapshot,
    DateTime createdAt,
    DateTime updatedAt,
    List<DosingSchedule> schedules,
    Supply? supply,
    List<Prescription> prescriptions,
  });

  @override
  $SupplyCopyWith<$Res>? get supply;
}

/// @nodoc
class __$$MedicationImplCopyWithImpl<$Res>
    extends _$MedicationCopyWithImpl<$Res, _$MedicationImpl>
    implements _$$MedicationImplCopyWith<$Res> {
  __$$MedicationImplCopyWithImpl(
    _$MedicationImpl _value,
    $Res Function(_$MedicationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profileId = null,
    Object? catalogProductKey = freezed,
    Object? catalogCountry = freezed,
    Object? name = null,
    Object? principle = freezed,
    Object? color = freezed,
    Object? category = null,
    Object? trackingMode = null,
    Object? requiresPrescription = null,
    Object? isPaused = null,
    Object? isArchived = null,
    Object? sharedWithCaregiver = null,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? catalogSnapshot = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? schedules = null,
    Object? supply = freezed,
    Object? prescriptions = null,
  }) {
    return _then(
      _$MedicationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
        catalogProductKey: freezed == catalogProductKey
            ? _value.catalogProductKey
            : catalogProductKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        catalogCountry: freezed == catalogCountry
            ? _value.catalogCountry
            : catalogCountry // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        principle: freezed == principle
            ? _value.principle
            : principle // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as MedicationCategory,
        trackingMode: null == trackingMode
            ? _value.trackingMode
            : trackingMode // ignore: cast_nullable_to_non_nullable
                  as TrackingMode,
        requiresPrescription: null == requiresPrescription
            ? _value.requiresPrescription
            : requiresPrescription // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        isArchived: null == isArchived
            ? _value.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        sharedWithCaregiver: null == sharedWithCaregiver
            ? _value.sharedWithCaregiver
            : sharedWithCaregiver // ignore: cast_nullable_to_non_nullable
                  as bool,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        catalogSnapshot: freezed == catalogSnapshot
            ? _value._catalogSnapshot
            : catalogSnapshot // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        schedules: null == schedules
            ? _value._schedules
            : schedules // ignore: cast_nullable_to_non_nullable
                  as List<DosingSchedule>,
        supply: freezed == supply
            ? _value.supply
            : supply // ignore: cast_nullable_to_non_nullable
                  as Supply?,
        prescriptions: null == prescriptions
            ? _value._prescriptions
            : prescriptions // ignore: cast_nullable_to_non_nullable
                  as List<Prescription>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicationImpl implements _Medication {
  const _$MedicationImpl({
    required this.id,
    required this.profileId,
    this.catalogProductKey,
    this.catalogCountry,
    required this.name,
    this.principle,
    this.color,
    this.category = MedicationCategory.farmaco,
    this.trackingMode = TrackingMode.passive,
    this.requiresPrescription = false,
    this.isPaused = false,
    this.isArchived = false,
    this.sharedWithCaregiver = false,
    this.imageUrl,
    this.notes,
    final Map<String, dynamic>? catalogSnapshot,
    required this.createdAt,
    required this.updatedAt,
    final List<DosingSchedule> schedules = const [],
    this.supply,
    final List<Prescription> prescriptions = const [],
  }) : _catalogSnapshot = catalogSnapshot,
       _schedules = schedules,
       _prescriptions = prescriptions;

  factory _$MedicationImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicationImplFromJson(json);

  @override
  final String id;
  @override
  final String profileId;
  @override
  final String? catalogProductKey;
  @override
  final String? catalogCountry;
  @override
  final String name;
  @override
  final String? principle;
  @override
  final String? color;
  @override
  @JsonKey()
  final MedicationCategory category;
  @override
  @JsonKey()
  final TrackingMode trackingMode;
  @override
  @JsonKey()
  final bool requiresPrescription;
  @override
  @JsonKey()
  final bool isPaused;
  @override
  @JsonKey()
  final bool isArchived;
  @override
  @JsonKey()
  final bool sharedWithCaregiver;
  @override
  final String? imageUrl;
  @override
  final String? notes;
  final Map<String, dynamic>? _catalogSnapshot;
  @override
  Map<String, dynamic>? get catalogSnapshot {
    final value = _catalogSnapshot;
    if (value == null) return null;
    if (_catalogSnapshot is EqualUnmodifiableMapView) return _catalogSnapshot;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  // Inline details (from MedicationWithDetails)
  final List<DosingSchedule> _schedules;
  // Inline details (from MedicationWithDetails)
  @override
  @JsonKey()
  List<DosingSchedule> get schedules {
    if (_schedules is EqualUnmodifiableListView) return _schedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedules);
  }

  @override
  final Supply? supply;
  final List<Prescription> _prescriptions;
  @override
  @JsonKey()
  List<Prescription> get prescriptions {
    if (_prescriptions is EqualUnmodifiableListView) return _prescriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_prescriptions);
  }

  @override
  String toString() {
    return 'Medication(id: $id, profileId: $profileId, catalogProductKey: $catalogProductKey, catalogCountry: $catalogCountry, name: $name, principle: $principle, color: $color, category: $category, trackingMode: $trackingMode, requiresPrescription: $requiresPrescription, isPaused: $isPaused, isArchived: $isArchived, sharedWithCaregiver: $sharedWithCaregiver, imageUrl: $imageUrl, notes: $notes, catalogSnapshot: $catalogSnapshot, createdAt: $createdAt, updatedAt: $updatedAt, schedules: $schedules, supply: $supply, prescriptions: $prescriptions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.catalogProductKey, catalogProductKey) ||
                other.catalogProductKey == catalogProductKey) &&
            (identical(other.catalogCountry, catalogCountry) ||
                other.catalogCountry == catalogCountry) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.principle, principle) ||
                other.principle == principle) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.trackingMode, trackingMode) ||
                other.trackingMode == trackingMode) &&
            (identical(other.requiresPrescription, requiresPrescription) ||
                other.requiresPrescription == requiresPrescription) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.sharedWithCaregiver, sharedWithCaregiver) ||
                other.sharedWithCaregiver == sharedWithCaregiver) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(
              other._catalogSnapshot,
              _catalogSnapshot,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(
              other._schedules,
              _schedules,
            ) &&
            (identical(other.supply, supply) || other.supply == supply) &&
            const DeepCollectionEquality().equals(
              other._prescriptions,
              _prescriptions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    profileId,
    catalogProductKey,
    catalogCountry,
    name,
    principle,
    color,
    category,
    trackingMode,
    requiresPrescription,
    isPaused,
    isArchived,
    sharedWithCaregiver,
    imageUrl,
    notes,
    const DeepCollectionEquality().hash(_catalogSnapshot),
    createdAt,
    updatedAt,
    const DeepCollectionEquality().hash(_schedules),
    supply,
    const DeepCollectionEquality().hash(_prescriptions),
  ]);

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      __$$MedicationImplCopyWithImpl<_$MedicationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicationImplToJson(this);
  }
}

abstract class _Medication implements Medication {
  const factory _Medication({
    required final String id,
    required final String profileId,
    final String? catalogProductKey,
    final String? catalogCountry,
    required final String name,
    final String? principle,
    final String? color,
    final MedicationCategory category,
    final TrackingMode trackingMode,
    final bool requiresPrescription,
    final bool isPaused,
    final bool isArchived,
    final bool sharedWithCaregiver,
    final String? imageUrl,
    final String? notes,
    final Map<String, dynamic>? catalogSnapshot,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final List<DosingSchedule> schedules,
    final Supply? supply,
    final List<Prescription> prescriptions,
  }) = _$MedicationImpl;

  factory _Medication.fromJson(Map<String, dynamic> json) =
      _$MedicationImpl.fromJson;

  @override
  String get id;
  @override
  String get profileId;
  @override
  String? get catalogProductKey;
  @override
  String? get catalogCountry;
  @override
  String get name;
  @override
  String? get principle;
  @override
  String? get color;
  @override
  MedicationCategory get category;
  @override
  TrackingMode get trackingMode;
  @override
  bool get requiresPrescription;
  @override
  bool get isPaused;
  @override
  bool get isArchived;
  @override
  bool get sharedWithCaregiver;
  @override
  String? get imageUrl;
  @override
  String? get notes;
  @override
  Map<String, dynamic>? get catalogSnapshot;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt; // Inline details (from MedicationWithDetails)
  @override
  List<DosingSchedule> get schedules;
  @override
  Supply? get supply;
  @override
  List<Prescription> get prescriptions;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
