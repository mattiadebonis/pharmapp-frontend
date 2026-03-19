// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles
    with TableInfo<$ProfilesTable, DbProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileTypeMeta = const VerificationMeta(
    'profileType',
  );
  @override
  late final GeneratedColumn<String> profileType = GeneratedColumn<String>(
    'profile_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('own'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentUserIdMeta = const VerificationMeta(
    'parentUserId',
  );
  @override
  late final GeneratedColumn<String> parentUserId = GeneratedColumn<String>(
    'parent_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    profileType,
    displayName,
    birthDate,
    color,
    emoji,
    parentUserId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('profile_type')) {
      context.handle(
        _profileTypeMeta,
        profileType.isAcceptableOrUnknown(
          data['profile_type']!,
          _profileTypeMeta,
        ),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    }
    if (data.containsKey('parent_user_id')) {
      context.handle(
        _parentUserIdMeta,
        parentUserId.isAcceptableOrUnknown(
          data['parent_user_id']!,
          _parentUserIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      profileType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_type'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      ),
      parentUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_user_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class DbProfile extends DataClass implements Insertable<DbProfile> {
  final String id;
  final String userId;
  final String profileType;
  final String displayName;
  final DateTime? birthDate;
  final String? color;
  final String? emoji;
  final String? parentUserId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbProfile({
    required this.id,
    required this.userId,
    required this.profileType,
    required this.displayName,
    this.birthDate,
    this.color,
    this.emoji,
    this.parentUserId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['profile_type'] = Variable<String>(profileType);
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || emoji != null) {
      map['emoji'] = Variable<String>(emoji);
    }
    if (!nullToAbsent || parentUserId != null) {
      map['parent_user_id'] = Variable<String>(parentUserId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      userId: Value(userId),
      profileType: Value(profileType),
      displayName: Value(displayName),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      emoji: emoji == null && nullToAbsent
          ? const Value.absent()
          : Value(emoji),
      parentUserId: parentUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentUserId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbProfile(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      profileType: serializer.fromJson<String>(json['profileType']),
      displayName: serializer.fromJson<String>(json['displayName']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      color: serializer.fromJson<String?>(json['color']),
      emoji: serializer.fromJson<String?>(json['emoji']),
      parentUserId: serializer.fromJson<String?>(json['parentUserId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'profileType': serializer.toJson<String>(profileType),
      'displayName': serializer.toJson<String>(displayName),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'color': serializer.toJson<String?>(color),
      'emoji': serializer.toJson<String?>(emoji),
      'parentUserId': serializer.toJson<String?>(parentUserId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbProfile copyWith({
    String? id,
    String? userId,
    String? profileType,
    String? displayName,
    Value<DateTime?> birthDate = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> emoji = const Value.absent(),
    Value<String?> parentUserId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbProfile(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    profileType: profileType ?? this.profileType,
    displayName: displayName ?? this.displayName,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    color: color.present ? color.value : this.color,
    emoji: emoji.present ? emoji.value : this.emoji,
    parentUserId: parentUserId.present ? parentUserId.value : this.parentUserId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbProfile copyWithCompanion(ProfilesCompanion data) {
    return DbProfile(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      profileType: data.profileType.present
          ? data.profileType.value
          : this.profileType,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      color: data.color.present ? data.color.value : this.color,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      parentUserId: data.parentUserId.present
          ? data.parentUserId.value
          : this.parentUserId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbProfile(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('profileType: $profileType, ')
          ..write('displayName: $displayName, ')
          ..write('birthDate: $birthDate, ')
          ..write('color: $color, ')
          ..write('emoji: $emoji, ')
          ..write('parentUserId: $parentUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    profileType,
    displayName,
    birthDate,
    color,
    emoji,
    parentUserId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbProfile &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.profileType == this.profileType &&
          other.displayName == this.displayName &&
          other.birthDate == this.birthDate &&
          other.color == this.color &&
          other.emoji == this.emoji &&
          other.parentUserId == this.parentUserId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilesCompanion extends UpdateCompanion<DbProfile> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> profileType;
  final Value<String> displayName;
  final Value<DateTime?> birthDate;
  final Value<String?> color;
  final Value<String?> emoji;
  final Value<String?> parentUserId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.profileType = const Value.absent(),
    this.displayName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.color = const Value.absent(),
    this.emoji = const Value.absent(),
    this.parentUserId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String userId,
    this.profileType = const Value.absent(),
    required String displayName,
    this.birthDate = const Value.absent(),
    this.color = const Value.absent(),
    this.emoji = const Value.absent(),
    this.parentUserId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       displayName = Value(displayName),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbProfile> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? profileType,
    Expression<String>? displayName,
    Expression<DateTime>? birthDate,
    Expression<String>? color,
    Expression<String>? emoji,
    Expression<String>? parentUserId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (profileType != null) 'profile_type': profileType,
      if (displayName != null) 'display_name': displayName,
      if (birthDate != null) 'birth_date': birthDate,
      if (color != null) 'color': color,
      if (emoji != null) 'emoji': emoji,
      if (parentUserId != null) 'parent_user_id': parentUserId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? profileType,
    Value<String>? displayName,
    Value<DateTime?>? birthDate,
    Value<String?>? color,
    Value<String?>? emoji,
    Value<String?>? parentUserId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      profileType: profileType ?? this.profileType,
      displayName: displayName ?? this.displayName,
      birthDate: birthDate ?? this.birthDate,
      color: color ?? this.color,
      emoji: emoji ?? this.emoji,
      parentUserId: parentUserId ?? this.parentUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (profileType.present) {
      map['profile_type'] = Variable<String>(profileType.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (parentUserId.present) {
      map['parent_user_id'] = Variable<String>(parentUserId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('profileType: $profileType, ')
          ..write('displayName: $displayName, ')
          ..write('birthDate: $birthDate, ')
          ..write('color: $color, ')
          ..write('emoji: $emoji, ')
          ..write('parentUserId: $parentUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, DbMedication> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catalogProductKeyMeta = const VerificationMeta(
    'catalogProductKey',
  );
  @override
  late final GeneratedColumn<String> catalogProductKey =
      GeneratedColumn<String>(
        'catalog_product_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _catalogCountryMeta = const VerificationMeta(
    'catalogCountry',
  );
  @override
  late final GeneratedColumn<String> catalogCountry = GeneratedColumn<String>(
    'catalog_country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _principleMeta = const VerificationMeta(
    'principle',
  );
  @override
  late final GeneratedColumn<String> principle = GeneratedColumn<String>(
    'principle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('farmaco'),
  );
  static const VerificationMeta _trackingModeMeta = const VerificationMeta(
    'trackingMode',
  );
  @override
  late final GeneratedColumn<String> trackingMode = GeneratedColumn<String>(
    'tracking_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('passive'),
  );
  static const VerificationMeta _requiresPrescriptionMeta =
      const VerificationMeta('requiresPrescription');
  @override
  late final GeneratedColumn<bool> requiresPrescription = GeneratedColumn<bool>(
    'requires_prescription',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_prescription" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPausedMeta = const VerificationMeta(
    'isPaused',
  );
  @override
  late final GeneratedColumn<bool> isPaused = GeneratedColumn<bool>(
    'is_paused',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_paused" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sharedWithCaregiverMeta =
      const VerificationMeta('sharedWithCaregiver');
  @override
  late final GeneratedColumn<bool> sharedWithCaregiver = GeneratedColumn<bool>(
    'shared_with_caregiver',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shared_with_caregiver" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catalogSnapshotMeta = const VerificationMeta(
    'catalogSnapshot',
  );
  @override
  late final GeneratedColumn<String> catalogSnapshot = GeneratedColumn<String>(
    'catalog_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
    catalogSnapshot,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbMedication> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('catalog_product_key')) {
      context.handle(
        _catalogProductKeyMeta,
        catalogProductKey.isAcceptableOrUnknown(
          data['catalog_product_key']!,
          _catalogProductKeyMeta,
        ),
      );
    }
    if (data.containsKey('catalog_country')) {
      context.handle(
        _catalogCountryMeta,
        catalogCountry.isAcceptableOrUnknown(
          data['catalog_country']!,
          _catalogCountryMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('principle')) {
      context.handle(
        _principleMeta,
        principle.isAcceptableOrUnknown(data['principle']!, _principleMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('tracking_mode')) {
      context.handle(
        _trackingModeMeta,
        trackingMode.isAcceptableOrUnknown(
          data['tracking_mode']!,
          _trackingModeMeta,
        ),
      );
    }
    if (data.containsKey('requires_prescription')) {
      context.handle(
        _requiresPrescriptionMeta,
        requiresPrescription.isAcceptableOrUnknown(
          data['requires_prescription']!,
          _requiresPrescriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_paused')) {
      context.handle(
        _isPausedMeta,
        isPaused.isAcceptableOrUnknown(data['is_paused']!, _isPausedMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('shared_with_caregiver')) {
      context.handle(
        _sharedWithCaregiverMeta,
        sharedWithCaregiver.isAcceptableOrUnknown(
          data['shared_with_caregiver']!,
          _sharedWithCaregiverMeta,
        ),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('catalog_snapshot')) {
      context.handle(
        _catalogSnapshotMeta,
        catalogSnapshot.isAcceptableOrUnknown(
          data['catalog_snapshot']!,
          _catalogSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbMedication map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbMedication(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      catalogProductKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_product_key'],
      ),
      catalogCountry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_country'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      principle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}principle'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      trackingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_mode'],
      )!,
      requiresPrescription: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_prescription'],
      )!,
      isPaused: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_paused'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      sharedWithCaregiver: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shared_with_caregiver'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      catalogSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_snapshot'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class DbMedication extends DataClass implements Insertable<DbMedication> {
  final String id;
  final String profileId;
  final String? catalogProductKey;
  final String? catalogCountry;
  final String name;
  final String? principle;
  final String? color;
  final String category;
  final String trackingMode;
  final bool requiresPrescription;
  final bool isPaused;
  final bool isArchived;
  final bool sharedWithCaregiver;
  final String? imageUrl;
  final String? notes;
  final String? catalogSnapshot;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbMedication({
    required this.id,
    required this.profileId,
    this.catalogProductKey,
    this.catalogCountry,
    required this.name,
    this.principle,
    this.color,
    required this.category,
    required this.trackingMode,
    required this.requiresPrescription,
    required this.isPaused,
    required this.isArchived,
    required this.sharedWithCaregiver,
    this.imageUrl,
    this.notes,
    this.catalogSnapshot,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    if (!nullToAbsent || catalogProductKey != null) {
      map['catalog_product_key'] = Variable<String>(catalogProductKey);
    }
    if (!nullToAbsent || catalogCountry != null) {
      map['catalog_country'] = Variable<String>(catalogCountry);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || principle != null) {
      map['principle'] = Variable<String>(principle);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['category'] = Variable<String>(category);
    map['tracking_mode'] = Variable<String>(trackingMode);
    map['requires_prescription'] = Variable<bool>(requiresPrescription);
    map['is_paused'] = Variable<bool>(isPaused);
    map['is_archived'] = Variable<bool>(isArchived);
    map['shared_with_caregiver'] = Variable<bool>(sharedWithCaregiver);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || catalogSnapshot != null) {
      map['catalog_snapshot'] = Variable<String>(catalogSnapshot);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      catalogProductKey: catalogProductKey == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogProductKey),
      catalogCountry: catalogCountry == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogCountry),
      name: Value(name),
      principle: principle == null && nullToAbsent
          ? const Value.absent()
          : Value(principle),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      category: Value(category),
      trackingMode: Value(trackingMode),
      requiresPrescription: Value(requiresPrescription),
      isPaused: Value(isPaused),
      isArchived: Value(isArchived),
      sharedWithCaregiver: Value(sharedWithCaregiver),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      catalogSnapshot: catalogSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogSnapshot),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbMedication.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbMedication(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      catalogProductKey: serializer.fromJson<String?>(
        json['catalogProductKey'],
      ),
      catalogCountry: serializer.fromJson<String?>(json['catalogCountry']),
      name: serializer.fromJson<String>(json['name']),
      principle: serializer.fromJson<String?>(json['principle']),
      color: serializer.fromJson<String?>(json['color']),
      category: serializer.fromJson<String>(json['category']),
      trackingMode: serializer.fromJson<String>(json['trackingMode']),
      requiresPrescription: serializer.fromJson<bool>(
        json['requiresPrescription'],
      ),
      isPaused: serializer.fromJson<bool>(json['isPaused']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      sharedWithCaregiver: serializer.fromJson<bool>(
        json['sharedWithCaregiver'],
      ),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      notes: serializer.fromJson<String?>(json['notes']),
      catalogSnapshot: serializer.fromJson<String?>(json['catalogSnapshot']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'catalogProductKey': serializer.toJson<String?>(catalogProductKey),
      'catalogCountry': serializer.toJson<String?>(catalogCountry),
      'name': serializer.toJson<String>(name),
      'principle': serializer.toJson<String?>(principle),
      'color': serializer.toJson<String?>(color),
      'category': serializer.toJson<String>(category),
      'trackingMode': serializer.toJson<String>(trackingMode),
      'requiresPrescription': serializer.toJson<bool>(requiresPrescription),
      'isPaused': serializer.toJson<bool>(isPaused),
      'isArchived': serializer.toJson<bool>(isArchived),
      'sharedWithCaregiver': serializer.toJson<bool>(sharedWithCaregiver),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'notes': serializer.toJson<String?>(notes),
      'catalogSnapshot': serializer.toJson<String?>(catalogSnapshot),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbMedication copyWith({
    String? id,
    String? profileId,
    Value<String?> catalogProductKey = const Value.absent(),
    Value<String?> catalogCountry = const Value.absent(),
    String? name,
    Value<String?> principle = const Value.absent(),
    Value<String?> color = const Value.absent(),
    String? category,
    String? trackingMode,
    bool? requiresPrescription,
    bool? isPaused,
    bool? isArchived,
    bool? sharedWithCaregiver,
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> catalogSnapshot = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbMedication(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    catalogProductKey: catalogProductKey.present
        ? catalogProductKey.value
        : this.catalogProductKey,
    catalogCountry: catalogCountry.present
        ? catalogCountry.value
        : this.catalogCountry,
    name: name ?? this.name,
    principle: principle.present ? principle.value : this.principle,
    color: color.present ? color.value : this.color,
    category: category ?? this.category,
    trackingMode: trackingMode ?? this.trackingMode,
    requiresPrescription: requiresPrescription ?? this.requiresPrescription,
    isPaused: isPaused ?? this.isPaused,
    isArchived: isArchived ?? this.isArchived,
    sharedWithCaregiver: sharedWithCaregiver ?? this.sharedWithCaregiver,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    notes: notes.present ? notes.value : this.notes,
    catalogSnapshot: catalogSnapshot.present
        ? catalogSnapshot.value
        : this.catalogSnapshot,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbMedication copyWithCompanion(MedicationsCompanion data) {
    return DbMedication(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      catalogProductKey: data.catalogProductKey.present
          ? data.catalogProductKey.value
          : this.catalogProductKey,
      catalogCountry: data.catalogCountry.present
          ? data.catalogCountry.value
          : this.catalogCountry,
      name: data.name.present ? data.name.value : this.name,
      principle: data.principle.present ? data.principle.value : this.principle,
      color: data.color.present ? data.color.value : this.color,
      category: data.category.present ? data.category.value : this.category,
      trackingMode: data.trackingMode.present
          ? data.trackingMode.value
          : this.trackingMode,
      requiresPrescription: data.requiresPrescription.present
          ? data.requiresPrescription.value
          : this.requiresPrescription,
      isPaused: data.isPaused.present ? data.isPaused.value : this.isPaused,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      sharedWithCaregiver: data.sharedWithCaregiver.present
          ? data.sharedWithCaregiver.value
          : this.sharedWithCaregiver,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      notes: data.notes.present ? data.notes.value : this.notes,
      catalogSnapshot: data.catalogSnapshot.present
          ? data.catalogSnapshot.value
          : this.catalogSnapshot,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbMedication(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('catalogProductKey: $catalogProductKey, ')
          ..write('catalogCountry: $catalogCountry, ')
          ..write('name: $name, ')
          ..write('principle: $principle, ')
          ..write('color: $color, ')
          ..write('category: $category, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('requiresPrescription: $requiresPrescription, ')
          ..write('isPaused: $isPaused, ')
          ..write('isArchived: $isArchived, ')
          ..write('sharedWithCaregiver: $sharedWithCaregiver, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('notes: $notes, ')
          ..write('catalogSnapshot: $catalogSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
    catalogSnapshot,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbMedication &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.catalogProductKey == this.catalogProductKey &&
          other.catalogCountry == this.catalogCountry &&
          other.name == this.name &&
          other.principle == this.principle &&
          other.color == this.color &&
          other.category == this.category &&
          other.trackingMode == this.trackingMode &&
          other.requiresPrescription == this.requiresPrescription &&
          other.isPaused == this.isPaused &&
          other.isArchived == this.isArchived &&
          other.sharedWithCaregiver == this.sharedWithCaregiver &&
          other.imageUrl == this.imageUrl &&
          other.notes == this.notes &&
          other.catalogSnapshot == this.catalogSnapshot &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationsCompanion extends UpdateCompanion<DbMedication> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String?> catalogProductKey;
  final Value<String?> catalogCountry;
  final Value<String> name;
  final Value<String?> principle;
  final Value<String?> color;
  final Value<String> category;
  final Value<String> trackingMode;
  final Value<bool> requiresPrescription;
  final Value<bool> isPaused;
  final Value<bool> isArchived;
  final Value<bool> sharedWithCaregiver;
  final Value<String?> imageUrl;
  final Value<String?> notes;
  final Value<String?> catalogSnapshot;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.catalogProductKey = const Value.absent(),
    this.catalogCountry = const Value.absent(),
    this.name = const Value.absent(),
    this.principle = const Value.absent(),
    this.color = const Value.absent(),
    this.category = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.requiresPrescription = const Value.absent(),
    this.isPaused = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sharedWithCaregiver = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.notes = const Value.absent(),
    this.catalogSnapshot = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsCompanion.insert({
    required String id,
    required String profileId,
    this.catalogProductKey = const Value.absent(),
    this.catalogCountry = const Value.absent(),
    required String name,
    this.principle = const Value.absent(),
    this.color = const Value.absent(),
    this.category = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.requiresPrescription = const Value.absent(),
    this.isPaused = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sharedWithCaregiver = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.notes = const Value.absent(),
    this.catalogSnapshot = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbMedication> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? catalogProductKey,
    Expression<String>? catalogCountry,
    Expression<String>? name,
    Expression<String>? principle,
    Expression<String>? color,
    Expression<String>? category,
    Expression<String>? trackingMode,
    Expression<bool>? requiresPrescription,
    Expression<bool>? isPaused,
    Expression<bool>? isArchived,
    Expression<bool>? sharedWithCaregiver,
    Expression<String>? imageUrl,
    Expression<String>? notes,
    Expression<String>? catalogSnapshot,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (catalogProductKey != null) 'catalog_product_key': catalogProductKey,
      if (catalogCountry != null) 'catalog_country': catalogCountry,
      if (name != null) 'name': name,
      if (principle != null) 'principle': principle,
      if (color != null) 'color': color,
      if (category != null) 'category': category,
      if (trackingMode != null) 'tracking_mode': trackingMode,
      if (requiresPrescription != null)
        'requires_prescription': requiresPrescription,
      if (isPaused != null) 'is_paused': isPaused,
      if (isArchived != null) 'is_archived': isArchived,
      if (sharedWithCaregiver != null)
        'shared_with_caregiver': sharedWithCaregiver,
      if (imageUrl != null) 'image_url': imageUrl,
      if (notes != null) 'notes': notes,
      if (catalogSnapshot != null) 'catalog_snapshot': catalogSnapshot,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String?>? catalogProductKey,
    Value<String?>? catalogCountry,
    Value<String>? name,
    Value<String?>? principle,
    Value<String?>? color,
    Value<String>? category,
    Value<String>? trackingMode,
    Value<bool>? requiresPrescription,
    Value<bool>? isPaused,
    Value<bool>? isArchived,
    Value<bool>? sharedWithCaregiver,
    Value<String?>? imageUrl,
    Value<String?>? notes,
    Value<String?>? catalogSnapshot,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MedicationsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      catalogProductKey: catalogProductKey ?? this.catalogProductKey,
      catalogCountry: catalogCountry ?? this.catalogCountry,
      name: name ?? this.name,
      principle: principle ?? this.principle,
      color: color ?? this.color,
      category: category ?? this.category,
      trackingMode: trackingMode ?? this.trackingMode,
      requiresPrescription: requiresPrescription ?? this.requiresPrescription,
      isPaused: isPaused ?? this.isPaused,
      isArchived: isArchived ?? this.isArchived,
      sharedWithCaregiver: sharedWithCaregiver ?? this.sharedWithCaregiver,
      imageUrl: imageUrl ?? this.imageUrl,
      notes: notes ?? this.notes,
      catalogSnapshot: catalogSnapshot ?? this.catalogSnapshot,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (catalogProductKey.present) {
      map['catalog_product_key'] = Variable<String>(catalogProductKey.value);
    }
    if (catalogCountry.present) {
      map['catalog_country'] = Variable<String>(catalogCountry.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (principle.present) {
      map['principle'] = Variable<String>(principle.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (trackingMode.present) {
      map['tracking_mode'] = Variable<String>(trackingMode.value);
    }
    if (requiresPrescription.present) {
      map['requires_prescription'] = Variable<bool>(requiresPrescription.value);
    }
    if (isPaused.present) {
      map['is_paused'] = Variable<bool>(isPaused.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (sharedWithCaregiver.present) {
      map['shared_with_caregiver'] = Variable<bool>(sharedWithCaregiver.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (catalogSnapshot.present) {
      map['catalog_snapshot'] = Variable<String>(catalogSnapshot.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('catalogProductKey: $catalogProductKey, ')
          ..write('catalogCountry: $catalogCountry, ')
          ..write('name: $name, ')
          ..write('principle: $principle, ')
          ..write('color: $color, ')
          ..write('category: $category, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('requiresPrescription: $requiresPrescription, ')
          ..write('isPaused: $isPaused, ')
          ..write('isArchived: $isArchived, ')
          ..write('sharedWithCaregiver: $sharedWithCaregiver, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('notes: $notes, ')
          ..write('catalogSnapshot: $catalogSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DosingSchedulesTable extends DosingSchedules
    with TableInfo<$DosingSchedulesTable, DbDosingSchedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DosingSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('scheduled'),
  );
  static const VerificationMeta _timesMeta = const VerificationMeta('times');
  @override
  late final GeneratedColumn<String> times = GeneratedColumn<String>(
    'times',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _pillsPerDoseMeta = const VerificationMeta(
    'pillsPerDose',
  );
  @override
  late final GeneratedColumn<double> pillsPerDose = GeneratedColumn<double>(
    'pills_per_dose',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _maxPerDayMeta = const VerificationMeta(
    'maxPerDay',
  );
  @override
  late final GeneratedColumn<int> maxPerDay = GeneratedColumn<int>(
    'max_per_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minIntervalHoursMeta = const VerificationMeta(
    'minIntervalHours',
  );
  @override
  late final GeneratedColumn<int> minIntervalHours = GeneratedColumn<int>(
    'min_interval_hours',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cycleDaysMeta = const VerificationMeta(
    'cycleDays',
  );
  @override
  late final GeneratedColumn<int> cycleDays = GeneratedColumn<int>(
    'cycle_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cycleStartDateMeta = const VerificationMeta(
    'cycleStartDate',
  );
  @override
  late final GeneratedColumn<DateTime> cycleStartDate =
      GeneratedColumn<DateTime>(
        'cycle_start_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _taperingStepsMeta = const VerificationMeta(
    'taperingSteps',
  );
  @override
  late final GeneratedColumn<String> taperingSteps = GeneratedColumn<String>(
    'tapering_steps',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rruleMeta = const VerificationMeta('rrule');
  @override
  late final GeneratedColumn<String> rrule = GeneratedColumn<String>(
    'rrule',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _importanceMeta = const VerificationMeta(
    'importance',
  );
  @override
  late final GeneratedColumn<String> importance = GeneratedColumn<String>(
    'importance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('standard'),
  );
  static const VerificationMeta _notificationLevelMeta = const VerificationMeta(
    'notificationLevel',
  );
  @override
  late final GeneratedColumn<String> notificationLevel =
      GeneratedColumn<String>(
        'notification_level',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('normal'),
      );
  static const VerificationMeta _snoozeMinutesMeta = const VerificationMeta(
    'snoozeMinutes',
  );
  @override
  late final GeneratedColumn<int> snoozeMinutes = GeneratedColumn<int>(
    'snooze_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _notificationsSilencedMeta =
      const VerificationMeta('notificationsSilenced');
  @override
  late final GeneratedColumn<bool> notificationsSilenced =
      GeneratedColumn<bool>(
        'notifications_silenced',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notifications_silenced" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    medicationId,
    scheduleType,
    times,
    pillsPerDose,
    maxPerDay,
    minIntervalHours,
    condition,
    cycleDays,
    cycleStartDate,
    taperingSteps,
    rrule,
    isActive,
    importance,
    notificationLevel,
    snoozeMinutes,
    notificationsSilenced,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dosing_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbDosingSchedule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    }
    if (data.containsKey('times')) {
      context.handle(
        _timesMeta,
        times.isAcceptableOrUnknown(data['times']!, _timesMeta),
      );
    }
    if (data.containsKey('pills_per_dose')) {
      context.handle(
        _pillsPerDoseMeta,
        pillsPerDose.isAcceptableOrUnknown(
          data['pills_per_dose']!,
          _pillsPerDoseMeta,
        ),
      );
    }
    if (data.containsKey('max_per_day')) {
      context.handle(
        _maxPerDayMeta,
        maxPerDay.isAcceptableOrUnknown(data['max_per_day']!, _maxPerDayMeta),
      );
    }
    if (data.containsKey('min_interval_hours')) {
      context.handle(
        _minIntervalHoursMeta,
        minIntervalHours.isAcceptableOrUnknown(
          data['min_interval_hours']!,
          _minIntervalHoursMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('cycle_days')) {
      context.handle(
        _cycleDaysMeta,
        cycleDays.isAcceptableOrUnknown(data['cycle_days']!, _cycleDaysMeta),
      );
    }
    if (data.containsKey('cycle_start_date')) {
      context.handle(
        _cycleStartDateMeta,
        cycleStartDate.isAcceptableOrUnknown(
          data['cycle_start_date']!,
          _cycleStartDateMeta,
        ),
      );
    }
    if (data.containsKey('tapering_steps')) {
      context.handle(
        _taperingStepsMeta,
        taperingSteps.isAcceptableOrUnknown(
          data['tapering_steps']!,
          _taperingStepsMeta,
        ),
      );
    }
    if (data.containsKey('rrule')) {
      context.handle(
        _rruleMeta,
        rrule.isAcceptableOrUnknown(data['rrule']!, _rruleMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('importance')) {
      context.handle(
        _importanceMeta,
        importance.isAcceptableOrUnknown(data['importance']!, _importanceMeta),
      );
    }
    if (data.containsKey('notification_level')) {
      context.handle(
        _notificationLevelMeta,
        notificationLevel.isAcceptableOrUnknown(
          data['notification_level']!,
          _notificationLevelMeta,
        ),
      );
    }
    if (data.containsKey('snooze_minutes')) {
      context.handle(
        _snoozeMinutesMeta,
        snoozeMinutes.isAcceptableOrUnknown(
          data['snooze_minutes']!,
          _snoozeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('notifications_silenced')) {
      context.handle(
        _notificationsSilencedMeta,
        notificationsSilenced.isAcceptableOrUnknown(
          data['notifications_silenced']!,
          _notificationsSilencedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbDosingSchedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbDosingSchedule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      times: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}times'],
      )!,
      pillsPerDose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pills_per_dose'],
      )!,
      maxPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_per_day'],
      ),
      minIntervalHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_interval_hours'],
      ),
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      ),
      cycleDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_days'],
      ),
      cycleStartDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cycle_start_date'],
      ),
      taperingSteps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tapering_steps'],
      ),
      rrule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rrule'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      importance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}importance'],
      )!,
      notificationLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notification_level'],
      )!,
      snoozeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snooze_minutes'],
      )!,
      notificationsSilenced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_silenced'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DosingSchedulesTable createAlias(String alias) {
    return $DosingSchedulesTable(attachedDatabase, alias);
  }
}

class DbDosingSchedule extends DataClass
    implements Insertable<DbDosingSchedule> {
  final String id;
  final String medicationId;
  final String scheduleType;
  final String times;
  final double pillsPerDose;
  final int? maxPerDay;
  final int? minIntervalHours;
  final String? condition;
  final int? cycleDays;
  final DateTime? cycleStartDate;
  final String? taperingSteps;
  final String? rrule;
  final bool isActive;
  final String importance;
  final String notificationLevel;
  final int snoozeMinutes;
  final bool notificationsSilenced;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbDosingSchedule({
    required this.id,
    required this.medicationId,
    required this.scheduleType,
    required this.times,
    required this.pillsPerDose,
    this.maxPerDay,
    this.minIntervalHours,
    this.condition,
    this.cycleDays,
    this.cycleStartDate,
    this.taperingSteps,
    this.rrule,
    required this.isActive,
    required this.importance,
    required this.notificationLevel,
    required this.snoozeMinutes,
    required this.notificationsSilenced,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['schedule_type'] = Variable<String>(scheduleType);
    map['times'] = Variable<String>(times);
    map['pills_per_dose'] = Variable<double>(pillsPerDose);
    if (!nullToAbsent || maxPerDay != null) {
      map['max_per_day'] = Variable<int>(maxPerDay);
    }
    if (!nullToAbsent || minIntervalHours != null) {
      map['min_interval_hours'] = Variable<int>(minIntervalHours);
    }
    if (!nullToAbsent || condition != null) {
      map['condition'] = Variable<String>(condition);
    }
    if (!nullToAbsent || cycleDays != null) {
      map['cycle_days'] = Variable<int>(cycleDays);
    }
    if (!nullToAbsent || cycleStartDate != null) {
      map['cycle_start_date'] = Variable<DateTime>(cycleStartDate);
    }
    if (!nullToAbsent || taperingSteps != null) {
      map['tapering_steps'] = Variable<String>(taperingSteps);
    }
    if (!nullToAbsent || rrule != null) {
      map['rrule'] = Variable<String>(rrule);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['importance'] = Variable<String>(importance);
    map['notification_level'] = Variable<String>(notificationLevel);
    map['snooze_minutes'] = Variable<int>(snoozeMinutes);
    map['notifications_silenced'] = Variable<bool>(notificationsSilenced);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DosingSchedulesCompanion toCompanion(bool nullToAbsent) {
    return DosingSchedulesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      scheduleType: Value(scheduleType),
      times: Value(times),
      pillsPerDose: Value(pillsPerDose),
      maxPerDay: maxPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(maxPerDay),
      minIntervalHours: minIntervalHours == null && nullToAbsent
          ? const Value.absent()
          : Value(minIntervalHours),
      condition: condition == null && nullToAbsent
          ? const Value.absent()
          : Value(condition),
      cycleDays: cycleDays == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleDays),
      cycleStartDate: cycleStartDate == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleStartDate),
      taperingSteps: taperingSteps == null && nullToAbsent
          ? const Value.absent()
          : Value(taperingSteps),
      rrule: rrule == null && nullToAbsent
          ? const Value.absent()
          : Value(rrule),
      isActive: Value(isActive),
      importance: Value(importance),
      notificationLevel: Value(notificationLevel),
      snoozeMinutes: Value(snoozeMinutes),
      notificationsSilenced: Value(notificationsSilenced),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbDosingSchedule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbDosingSchedule(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      times: serializer.fromJson<String>(json['times']),
      pillsPerDose: serializer.fromJson<double>(json['pillsPerDose']),
      maxPerDay: serializer.fromJson<int?>(json['maxPerDay']),
      minIntervalHours: serializer.fromJson<int?>(json['minIntervalHours']),
      condition: serializer.fromJson<String?>(json['condition']),
      cycleDays: serializer.fromJson<int?>(json['cycleDays']),
      cycleStartDate: serializer.fromJson<DateTime?>(json['cycleStartDate']),
      taperingSteps: serializer.fromJson<String?>(json['taperingSteps']),
      rrule: serializer.fromJson<String?>(json['rrule']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      importance: serializer.fromJson<String>(json['importance']),
      notificationLevel: serializer.fromJson<String>(json['notificationLevel']),
      snoozeMinutes: serializer.fromJson<int>(json['snoozeMinutes']),
      notificationsSilenced: serializer.fromJson<bool>(
        json['notificationsSilenced'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'times': serializer.toJson<String>(times),
      'pillsPerDose': serializer.toJson<double>(pillsPerDose),
      'maxPerDay': serializer.toJson<int?>(maxPerDay),
      'minIntervalHours': serializer.toJson<int?>(minIntervalHours),
      'condition': serializer.toJson<String?>(condition),
      'cycleDays': serializer.toJson<int?>(cycleDays),
      'cycleStartDate': serializer.toJson<DateTime?>(cycleStartDate),
      'taperingSteps': serializer.toJson<String?>(taperingSteps),
      'rrule': serializer.toJson<String?>(rrule),
      'isActive': serializer.toJson<bool>(isActive),
      'importance': serializer.toJson<String>(importance),
      'notificationLevel': serializer.toJson<String>(notificationLevel),
      'snoozeMinutes': serializer.toJson<int>(snoozeMinutes),
      'notificationsSilenced': serializer.toJson<bool>(notificationsSilenced),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbDosingSchedule copyWith({
    String? id,
    String? medicationId,
    String? scheduleType,
    String? times,
    double? pillsPerDose,
    Value<int?> maxPerDay = const Value.absent(),
    Value<int?> minIntervalHours = const Value.absent(),
    Value<String?> condition = const Value.absent(),
    Value<int?> cycleDays = const Value.absent(),
    Value<DateTime?> cycleStartDate = const Value.absent(),
    Value<String?> taperingSteps = const Value.absent(),
    Value<String?> rrule = const Value.absent(),
    bool? isActive,
    String? importance,
    String? notificationLevel,
    int? snoozeMinutes,
    bool? notificationsSilenced,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbDosingSchedule(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    scheduleType: scheduleType ?? this.scheduleType,
    times: times ?? this.times,
    pillsPerDose: pillsPerDose ?? this.pillsPerDose,
    maxPerDay: maxPerDay.present ? maxPerDay.value : this.maxPerDay,
    minIntervalHours: minIntervalHours.present
        ? minIntervalHours.value
        : this.minIntervalHours,
    condition: condition.present ? condition.value : this.condition,
    cycleDays: cycleDays.present ? cycleDays.value : this.cycleDays,
    cycleStartDate: cycleStartDate.present
        ? cycleStartDate.value
        : this.cycleStartDate,
    taperingSteps: taperingSteps.present
        ? taperingSteps.value
        : this.taperingSteps,
    rrule: rrule.present ? rrule.value : this.rrule,
    isActive: isActive ?? this.isActive,
    importance: importance ?? this.importance,
    notificationLevel: notificationLevel ?? this.notificationLevel,
    snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    notificationsSilenced: notificationsSilenced ?? this.notificationsSilenced,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbDosingSchedule copyWithCompanion(DosingSchedulesCompanion data) {
    return DbDosingSchedule(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      times: data.times.present ? data.times.value : this.times,
      pillsPerDose: data.pillsPerDose.present
          ? data.pillsPerDose.value
          : this.pillsPerDose,
      maxPerDay: data.maxPerDay.present ? data.maxPerDay.value : this.maxPerDay,
      minIntervalHours: data.minIntervalHours.present
          ? data.minIntervalHours.value
          : this.minIntervalHours,
      condition: data.condition.present ? data.condition.value : this.condition,
      cycleDays: data.cycleDays.present ? data.cycleDays.value : this.cycleDays,
      cycleStartDate: data.cycleStartDate.present
          ? data.cycleStartDate.value
          : this.cycleStartDate,
      taperingSteps: data.taperingSteps.present
          ? data.taperingSteps.value
          : this.taperingSteps,
      rrule: data.rrule.present ? data.rrule.value : this.rrule,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      importance: data.importance.present
          ? data.importance.value
          : this.importance,
      notificationLevel: data.notificationLevel.present
          ? data.notificationLevel.value
          : this.notificationLevel,
      snoozeMinutes: data.snoozeMinutes.present
          ? data.snoozeMinutes.value
          : this.snoozeMinutes,
      notificationsSilenced: data.notificationsSilenced.present
          ? data.notificationsSilenced.value
          : this.notificationsSilenced,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbDosingSchedule(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('times: $times, ')
          ..write('pillsPerDose: $pillsPerDose, ')
          ..write('maxPerDay: $maxPerDay, ')
          ..write('minIntervalHours: $minIntervalHours, ')
          ..write('condition: $condition, ')
          ..write('cycleDays: $cycleDays, ')
          ..write('cycleStartDate: $cycleStartDate, ')
          ..write('taperingSteps: $taperingSteps, ')
          ..write('rrule: $rrule, ')
          ..write('isActive: $isActive, ')
          ..write('importance: $importance, ')
          ..write('notificationLevel: $notificationLevel, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('notificationsSilenced: $notificationsSilenced, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    medicationId,
    scheduleType,
    times,
    pillsPerDose,
    maxPerDay,
    minIntervalHours,
    condition,
    cycleDays,
    cycleStartDate,
    taperingSteps,
    rrule,
    isActive,
    importance,
    notificationLevel,
    snoozeMinutes,
    notificationsSilenced,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbDosingSchedule &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.scheduleType == this.scheduleType &&
          other.times == this.times &&
          other.pillsPerDose == this.pillsPerDose &&
          other.maxPerDay == this.maxPerDay &&
          other.minIntervalHours == this.minIntervalHours &&
          other.condition == this.condition &&
          other.cycleDays == this.cycleDays &&
          other.cycleStartDate == this.cycleStartDate &&
          other.taperingSteps == this.taperingSteps &&
          other.rrule == this.rrule &&
          other.isActive == this.isActive &&
          other.importance == this.importance &&
          other.notificationLevel == this.notificationLevel &&
          other.snoozeMinutes == this.snoozeMinutes &&
          other.notificationsSilenced == this.notificationsSilenced &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DosingSchedulesCompanion extends UpdateCompanion<DbDosingSchedule> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String> scheduleType;
  final Value<String> times;
  final Value<double> pillsPerDose;
  final Value<int?> maxPerDay;
  final Value<int?> minIntervalHours;
  final Value<String?> condition;
  final Value<int?> cycleDays;
  final Value<DateTime?> cycleStartDate;
  final Value<String?> taperingSteps;
  final Value<String?> rrule;
  final Value<bool> isActive;
  final Value<String> importance;
  final Value<String> notificationLevel;
  final Value<int> snoozeMinutes;
  final Value<bool> notificationsSilenced;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DosingSchedulesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.times = const Value.absent(),
    this.pillsPerDose = const Value.absent(),
    this.maxPerDay = const Value.absent(),
    this.minIntervalHours = const Value.absent(),
    this.condition = const Value.absent(),
    this.cycleDays = const Value.absent(),
    this.cycleStartDate = const Value.absent(),
    this.taperingSteps = const Value.absent(),
    this.rrule = const Value.absent(),
    this.isActive = const Value.absent(),
    this.importance = const Value.absent(),
    this.notificationLevel = const Value.absent(),
    this.snoozeMinutes = const Value.absent(),
    this.notificationsSilenced = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DosingSchedulesCompanion.insert({
    required String id,
    required String medicationId,
    this.scheduleType = const Value.absent(),
    this.times = const Value.absent(),
    this.pillsPerDose = const Value.absent(),
    this.maxPerDay = const Value.absent(),
    this.minIntervalHours = const Value.absent(),
    this.condition = const Value.absent(),
    this.cycleDays = const Value.absent(),
    this.cycleStartDate = const Value.absent(),
    this.taperingSteps = const Value.absent(),
    this.rrule = const Value.absent(),
    this.isActive = const Value.absent(),
    this.importance = const Value.absent(),
    this.notificationLevel = const Value.absent(),
    this.snoozeMinutes = const Value.absent(),
    this.notificationsSilenced = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       medicationId = Value(medicationId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbDosingSchedule> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? scheduleType,
    Expression<String>? times,
    Expression<double>? pillsPerDose,
    Expression<int>? maxPerDay,
    Expression<int>? minIntervalHours,
    Expression<String>? condition,
    Expression<int>? cycleDays,
    Expression<DateTime>? cycleStartDate,
    Expression<String>? taperingSteps,
    Expression<String>? rrule,
    Expression<bool>? isActive,
    Expression<String>? importance,
    Expression<String>? notificationLevel,
    Expression<int>? snoozeMinutes,
    Expression<bool>? notificationsSilenced,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (times != null) 'times': times,
      if (pillsPerDose != null) 'pills_per_dose': pillsPerDose,
      if (maxPerDay != null) 'max_per_day': maxPerDay,
      if (minIntervalHours != null) 'min_interval_hours': minIntervalHours,
      if (condition != null) 'condition': condition,
      if (cycleDays != null) 'cycle_days': cycleDays,
      if (cycleStartDate != null) 'cycle_start_date': cycleStartDate,
      if (taperingSteps != null) 'tapering_steps': taperingSteps,
      if (rrule != null) 'rrule': rrule,
      if (isActive != null) 'is_active': isActive,
      if (importance != null) 'importance': importance,
      if (notificationLevel != null) 'notification_level': notificationLevel,
      if (snoozeMinutes != null) 'snooze_minutes': snoozeMinutes,
      if (notificationsSilenced != null)
        'notifications_silenced': notificationsSilenced,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DosingSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? medicationId,
    Value<String>? scheduleType,
    Value<String>? times,
    Value<double>? pillsPerDose,
    Value<int?>? maxPerDay,
    Value<int?>? minIntervalHours,
    Value<String?>? condition,
    Value<int?>? cycleDays,
    Value<DateTime?>? cycleStartDate,
    Value<String?>? taperingSteps,
    Value<String?>? rrule,
    Value<bool>? isActive,
    Value<String>? importance,
    Value<String>? notificationLevel,
    Value<int>? snoozeMinutes,
    Value<bool>? notificationsSilenced,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DosingSchedulesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      scheduleType: scheduleType ?? this.scheduleType,
      times: times ?? this.times,
      pillsPerDose: pillsPerDose ?? this.pillsPerDose,
      maxPerDay: maxPerDay ?? this.maxPerDay,
      minIntervalHours: minIntervalHours ?? this.minIntervalHours,
      condition: condition ?? this.condition,
      cycleDays: cycleDays ?? this.cycleDays,
      cycleStartDate: cycleStartDate ?? this.cycleStartDate,
      taperingSteps: taperingSteps ?? this.taperingSteps,
      rrule: rrule ?? this.rrule,
      isActive: isActive ?? this.isActive,
      importance: importance ?? this.importance,
      notificationLevel: notificationLevel ?? this.notificationLevel,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
      notificationsSilenced:
          notificationsSilenced ?? this.notificationsSilenced,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (times.present) {
      map['times'] = Variable<String>(times.value);
    }
    if (pillsPerDose.present) {
      map['pills_per_dose'] = Variable<double>(pillsPerDose.value);
    }
    if (maxPerDay.present) {
      map['max_per_day'] = Variable<int>(maxPerDay.value);
    }
    if (minIntervalHours.present) {
      map['min_interval_hours'] = Variable<int>(minIntervalHours.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (cycleDays.present) {
      map['cycle_days'] = Variable<int>(cycleDays.value);
    }
    if (cycleStartDate.present) {
      map['cycle_start_date'] = Variable<DateTime>(cycleStartDate.value);
    }
    if (taperingSteps.present) {
      map['tapering_steps'] = Variable<String>(taperingSteps.value);
    }
    if (rrule.present) {
      map['rrule'] = Variable<String>(rrule.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (importance.present) {
      map['importance'] = Variable<String>(importance.value);
    }
    if (notificationLevel.present) {
      map['notification_level'] = Variable<String>(notificationLevel.value);
    }
    if (snoozeMinutes.present) {
      map['snooze_minutes'] = Variable<int>(snoozeMinutes.value);
    }
    if (notificationsSilenced.present) {
      map['notifications_silenced'] = Variable<bool>(
        notificationsSilenced.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DosingSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('times: $times, ')
          ..write('pillsPerDose: $pillsPerDose, ')
          ..write('maxPerDay: $maxPerDay, ')
          ..write('minIntervalHours: $minIntervalHours, ')
          ..write('condition: $condition, ')
          ..write('cycleDays: $cycleDays, ')
          ..write('cycleStartDate: $cycleStartDate, ')
          ..write('taperingSteps: $taperingSteps, ')
          ..write('rrule: $rrule, ')
          ..write('isActive: $isActive, ')
          ..write('importance: $importance, ')
          ..write('notificationLevel: $notificationLevel, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('notificationsSilenced: $notificationsSilenced, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SuppliesTable extends Supplies with TableInfo<$SuppliesTable, DbSupply> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pillsAtPurchaseMeta = const VerificationMeta(
    'pillsAtPurchase',
  );
  @override
  late final GeneratedColumn<double> pillsAtPurchase = GeneratedColumn<double>(
    'pills_at_purchase',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentPillsMeta = const VerificationMeta(
    'currentPills',
  );
  @override
  late final GeneratedColumn<double> currentPills = GeneratedColumn<double>(
    'current_pills',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refillThresholdDaysMeta =
      const VerificationMeta('refillThresholdDays');
  @override
  late final GeneratedColumn<int> refillThresholdDays = GeneratedColumn<int>(
    'refill_threshold_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _packageUnitsMeta = const VerificationMeta(
    'packageUnits',
  );
  @override
  late final GeneratedColumn<int> packageUnits = GeneratedColumn<int>(
    'package_units',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packageLabelMeta = const VerificationMeta(
    'packageLabel',
  );
  @override
  late final GeneratedColumn<String> packageLabel = GeneratedColumn<String>(
    'package_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplies';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbSupply> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('pills_at_purchase')) {
      context.handle(
        _pillsAtPurchaseMeta,
        pillsAtPurchase.isAcceptableOrUnknown(
          data['pills_at_purchase']!,
          _pillsAtPurchaseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pillsAtPurchaseMeta);
    }
    if (data.containsKey('current_pills')) {
      context.handle(
        _currentPillsMeta,
        currentPills.isAcceptableOrUnknown(
          data['current_pills']!,
          _currentPillsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentPillsMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('refill_threshold_days')) {
      context.handle(
        _refillThresholdDaysMeta,
        refillThresholdDays.isAcceptableOrUnknown(
          data['refill_threshold_days']!,
          _refillThresholdDaysMeta,
        ),
      );
    }
    if (data.containsKey('package_units')) {
      context.handle(
        _packageUnitsMeta,
        packageUnits.isAcceptableOrUnknown(
          data['package_units']!,
          _packageUnitsMeta,
        ),
      );
    }
    if (data.containsKey('package_label')) {
      context.handle(
        _packageLabelMeta,
        packageLabel.isAcceptableOrUnknown(
          data['package_label']!,
          _packageLabelMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbSupply map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbSupply(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      pillsAtPurchase: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pills_at_purchase'],
      )!,
      currentPills: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_pills'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      )!,
      refillThresholdDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refill_threshold_days'],
      )!,
      packageUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}package_units'],
      ),
      packageLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_label'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SuppliesTable createAlias(String alias) {
    return $SuppliesTable(attachedDatabase, alias);
  }
}

class DbSupply extends DataClass implements Insertable<DbSupply> {
  final String id;
  final String medicationId;
  final double pillsAtPurchase;
  final double currentPills;
  final DateTime purchaseDate;
  final int refillThresholdDays;
  final int? packageUnits;
  final String? packageLabel;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbSupply({
    required this.id,
    required this.medicationId,
    required this.pillsAtPurchase,
    required this.currentPills,
    required this.purchaseDate,
    required this.refillThresholdDays,
    this.packageUnits,
    this.packageLabel,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['pills_at_purchase'] = Variable<double>(pillsAtPurchase);
    map['current_pills'] = Variable<double>(currentPills);
    map['purchase_date'] = Variable<DateTime>(purchaseDate);
    map['refill_threshold_days'] = Variable<int>(refillThresholdDays);
    if (!nullToAbsent || packageUnits != null) {
      map['package_units'] = Variable<int>(packageUnits);
    }
    if (!nullToAbsent || packageLabel != null) {
      map['package_label'] = Variable<String>(packageLabel);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SuppliesCompanion toCompanion(bool nullToAbsent) {
    return SuppliesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      pillsAtPurchase: Value(pillsAtPurchase),
      currentPills: Value(currentPills),
      purchaseDate: Value(purchaseDate),
      refillThresholdDays: Value(refillThresholdDays),
      packageUnits: packageUnits == null && nullToAbsent
          ? const Value.absent()
          : Value(packageUnits),
      packageLabel: packageLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(packageLabel),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbSupply.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbSupply(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      pillsAtPurchase: serializer.fromJson<double>(json['pillsAtPurchase']),
      currentPills: serializer.fromJson<double>(json['currentPills']),
      purchaseDate: serializer.fromJson<DateTime>(json['purchaseDate']),
      refillThresholdDays: serializer.fromJson<int>(
        json['refillThresholdDays'],
      ),
      packageUnits: serializer.fromJson<int?>(json['packageUnits']),
      packageLabel: serializer.fromJson<String?>(json['packageLabel']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'pillsAtPurchase': serializer.toJson<double>(pillsAtPurchase),
      'currentPills': serializer.toJson<double>(currentPills),
      'purchaseDate': serializer.toJson<DateTime>(purchaseDate),
      'refillThresholdDays': serializer.toJson<int>(refillThresholdDays),
      'packageUnits': serializer.toJson<int?>(packageUnits),
      'packageLabel': serializer.toJson<String?>(packageLabel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbSupply copyWith({
    String? id,
    String? medicationId,
    double? pillsAtPurchase,
    double? currentPills,
    DateTime? purchaseDate,
    int? refillThresholdDays,
    Value<int?> packageUnits = const Value.absent(),
    Value<String?> packageLabel = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbSupply(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    pillsAtPurchase: pillsAtPurchase ?? this.pillsAtPurchase,
    currentPills: currentPills ?? this.currentPills,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    refillThresholdDays: refillThresholdDays ?? this.refillThresholdDays,
    packageUnits: packageUnits.present ? packageUnits.value : this.packageUnits,
    packageLabel: packageLabel.present ? packageLabel.value : this.packageLabel,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbSupply copyWithCompanion(SuppliesCompanion data) {
    return DbSupply(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      pillsAtPurchase: data.pillsAtPurchase.present
          ? data.pillsAtPurchase.value
          : this.pillsAtPurchase,
      currentPills: data.currentPills.present
          ? data.currentPills.value
          : this.currentPills,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      refillThresholdDays: data.refillThresholdDays.present
          ? data.refillThresholdDays.value
          : this.refillThresholdDays,
      packageUnits: data.packageUnits.present
          ? data.packageUnits.value
          : this.packageUnits,
      packageLabel: data.packageLabel.present
          ? data.packageLabel.value
          : this.packageLabel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbSupply(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('pillsAtPurchase: $pillsAtPurchase, ')
          ..write('currentPills: $currentPills, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('refillThresholdDays: $refillThresholdDays, ')
          ..write('packageUnits: $packageUnits, ')
          ..write('packageLabel: $packageLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbSupply &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.pillsAtPurchase == this.pillsAtPurchase &&
          other.currentPills == this.currentPills &&
          other.purchaseDate == this.purchaseDate &&
          other.refillThresholdDays == this.refillThresholdDays &&
          other.packageUnits == this.packageUnits &&
          other.packageLabel == this.packageLabel &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SuppliesCompanion extends UpdateCompanion<DbSupply> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<double> pillsAtPurchase;
  final Value<double> currentPills;
  final Value<DateTime> purchaseDate;
  final Value<int> refillThresholdDays;
  final Value<int?> packageUnits;
  final Value<String?> packageLabel;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SuppliesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.pillsAtPurchase = const Value.absent(),
    this.currentPills = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.refillThresholdDays = const Value.absent(),
    this.packageUnits = const Value.absent(),
    this.packageLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SuppliesCompanion.insert({
    required String id,
    required String medicationId,
    required double pillsAtPurchase,
    required double currentPills,
    required DateTime purchaseDate,
    this.refillThresholdDays = const Value.absent(),
    this.packageUnits = const Value.absent(),
    this.packageLabel = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       medicationId = Value(medicationId),
       pillsAtPurchase = Value(pillsAtPurchase),
       currentPills = Value(currentPills),
       purchaseDate = Value(purchaseDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbSupply> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<double>? pillsAtPurchase,
    Expression<double>? currentPills,
    Expression<DateTime>? purchaseDate,
    Expression<int>? refillThresholdDays,
    Expression<int>? packageUnits,
    Expression<String>? packageLabel,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (pillsAtPurchase != null) 'pills_at_purchase': pillsAtPurchase,
      if (currentPills != null) 'current_pills': currentPills,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (refillThresholdDays != null)
        'refill_threshold_days': refillThresholdDays,
      if (packageUnits != null) 'package_units': packageUnits,
      if (packageLabel != null) 'package_label': packageLabel,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SuppliesCompanion copyWith({
    Value<String>? id,
    Value<String>? medicationId,
    Value<double>? pillsAtPurchase,
    Value<double>? currentPills,
    Value<DateTime>? purchaseDate,
    Value<int>? refillThresholdDays,
    Value<int?>? packageUnits,
    Value<String?>? packageLabel,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SuppliesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      pillsAtPurchase: pillsAtPurchase ?? this.pillsAtPurchase,
      currentPills: currentPills ?? this.currentPills,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      refillThresholdDays: refillThresholdDays ?? this.refillThresholdDays,
      packageUnits: packageUnits ?? this.packageUnits,
      packageLabel: packageLabel ?? this.packageLabel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (pillsAtPurchase.present) {
      map['pills_at_purchase'] = Variable<double>(pillsAtPurchase.value);
    }
    if (currentPills.present) {
      map['current_pills'] = Variable<double>(currentPills.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (refillThresholdDays.present) {
      map['refill_threshold_days'] = Variable<int>(refillThresholdDays.value);
    }
    if (packageUnits.present) {
      map['package_units'] = Variable<int>(packageUnits.value);
    }
    if (packageLabel.present) {
      map['package_label'] = Variable<String>(packageLabel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('pillsAtPurchase: $pillsAtPurchase, ')
          ..write('currentPills: $currentPills, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('refillThresholdDays: $refillThresholdDays, ')
          ..write('packageUnits: $packageUnits, ')
          ..write('packageLabel: $packageLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionsTable extends Prescriptions
    with TableInfo<$PrescriptionsTable, DbPrescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doctorIdMeta = const VerificationMeta(
    'doctorId',
  );
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
    'doctor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prescriptionTypeMeta = const VerificationMeta(
    'prescriptionType',
  );
  @override
  late final GeneratedColumn<String> prescriptionType = GeneratedColumn<String>(
    'prescription_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ricetta_rossa'),
  );
  static const VerificationMeta _issuedDateMeta = const VerificationMeta(
    'issuedDate',
  );
  @override
  late final GeneratedColumn<DateTime> issuedDate = GeneratedColumn<DateTime>(
    'issued_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalPackagesMeta = const VerificationMeta(
    'totalPackages',
  );
  @override
  late final GeneratedColumn<int> totalPackages = GeneratedColumn<int>(
    'total_packages',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _remainingPackagesMeta = const VerificationMeta(
    'remainingPackages',
  );
  @override
  late final GeneratedColumn<int> remainingPackages = GeneratedColumn<int>(
    'remaining_packages',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbPrescription> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(
        _doctorIdMeta,
        doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta),
      );
    }
    if (data.containsKey('prescription_type')) {
      context.handle(
        _prescriptionTypeMeta,
        prescriptionType.isAcceptableOrUnknown(
          data['prescription_type']!,
          _prescriptionTypeMeta,
        ),
      );
    }
    if (data.containsKey('issued_date')) {
      context.handle(
        _issuedDateMeta,
        issuedDate.isAcceptableOrUnknown(data['issued_date']!, _issuedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_issuedDateMeta);
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    } else if (isInserting) {
      context.missing(_expiryDateMeta);
    }
    if (data.containsKey('total_packages')) {
      context.handle(
        _totalPackagesMeta,
        totalPackages.isAcceptableOrUnknown(
          data['total_packages']!,
          _totalPackagesMeta,
        ),
      );
    }
    if (data.containsKey('remaining_packages')) {
      context.handle(
        _remainingPackagesMeta,
        remainingPackages.isAcceptableOrUnknown(
          data['remaining_packages']!,
          _remainingPackagesMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbPrescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbPrescription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      doctorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doctor_id'],
      ),
      prescriptionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_type'],
      )!,
      issuedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issued_date'],
      )!,
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      )!,
      totalPackages: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_packages'],
      )!,
      remainingPackages: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_packages'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PrescriptionsTable createAlias(String alias) {
    return $PrescriptionsTable(attachedDatabase, alias);
  }
}

class DbPrescription extends DataClass implements Insertable<DbPrescription> {
  final String id;
  final String medicationId;
  final String? doctorId;
  final String prescriptionType;
  final DateTime issuedDate;
  final DateTime expiryDate;
  final int totalPackages;
  final int remainingPackages;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbPrescription({
    required this.id,
    required this.medicationId,
    this.doctorId,
    required this.prescriptionType,
    required this.issuedDate,
    required this.expiryDate,
    required this.totalPackages,
    required this.remainingPackages,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    if (!nullToAbsent || doctorId != null) {
      map['doctor_id'] = Variable<String>(doctorId);
    }
    map['prescription_type'] = Variable<String>(prescriptionType);
    map['issued_date'] = Variable<DateTime>(issuedDate);
    map['expiry_date'] = Variable<DateTime>(expiryDate);
    map['total_packages'] = Variable<int>(totalPackages);
    map['remaining_packages'] = Variable<int>(remainingPackages);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      doctorId: doctorId == null && nullToAbsent
          ? const Value.absent()
          : Value(doctorId),
      prescriptionType: Value(prescriptionType),
      issuedDate: Value(issuedDate),
      expiryDate: Value(expiryDate),
      totalPackages: Value(totalPackages),
      remainingPackages: Value(remainingPackages),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbPrescription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbPrescription(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      doctorId: serializer.fromJson<String?>(json['doctorId']),
      prescriptionType: serializer.fromJson<String>(json['prescriptionType']),
      issuedDate: serializer.fromJson<DateTime>(json['issuedDate']),
      expiryDate: serializer.fromJson<DateTime>(json['expiryDate']),
      totalPackages: serializer.fromJson<int>(json['totalPackages']),
      remainingPackages: serializer.fromJson<int>(json['remainingPackages']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'doctorId': serializer.toJson<String?>(doctorId),
      'prescriptionType': serializer.toJson<String>(prescriptionType),
      'issuedDate': serializer.toJson<DateTime>(issuedDate),
      'expiryDate': serializer.toJson<DateTime>(expiryDate),
      'totalPackages': serializer.toJson<int>(totalPackages),
      'remainingPackages': serializer.toJson<int>(remainingPackages),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbPrescription copyWith({
    String? id,
    String? medicationId,
    Value<String?> doctorId = const Value.absent(),
    String? prescriptionType,
    DateTime? issuedDate,
    DateTime? expiryDate,
    int? totalPackages,
    int? remainingPackages,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbPrescription(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    doctorId: doctorId.present ? doctorId.value : this.doctorId,
    prescriptionType: prescriptionType ?? this.prescriptionType,
    issuedDate: issuedDate ?? this.issuedDate,
    expiryDate: expiryDate ?? this.expiryDate,
    totalPackages: totalPackages ?? this.totalPackages,
    remainingPackages: remainingPackages ?? this.remainingPackages,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbPrescription copyWithCompanion(PrescriptionsCompanion data) {
    return DbPrescription(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      prescriptionType: data.prescriptionType.present
          ? data.prescriptionType.value
          : this.prescriptionType,
      issuedDate: data.issuedDate.present
          ? data.issuedDate.value
          : this.issuedDate,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      totalPackages: data.totalPackages.present
          ? data.totalPackages.value
          : this.totalPackages,
      remainingPackages: data.remainingPackages.present
          ? data.remainingPackages.value
          : this.remainingPackages,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbPrescription(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('doctorId: $doctorId, ')
          ..write('prescriptionType: $prescriptionType, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('totalPackages: $totalPackages, ')
          ..write('remainingPackages: $remainingPackages, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbPrescription &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.doctorId == this.doctorId &&
          other.prescriptionType == this.prescriptionType &&
          other.issuedDate == this.issuedDate &&
          other.expiryDate == this.expiryDate &&
          other.totalPackages == this.totalPackages &&
          other.remainingPackages == this.remainingPackages &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PrescriptionsCompanion extends UpdateCompanion<DbPrescription> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String?> doctorId;
  final Value<String> prescriptionType;
  final Value<DateTime> issuedDate;
  final Value<DateTime> expiryDate;
  final Value<int> totalPackages;
  final Value<int> remainingPackages;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PrescriptionsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.prescriptionType = const Value.absent(),
    this.issuedDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.totalPackages = const Value.absent(),
    this.remainingPackages = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionsCompanion.insert({
    required String id,
    required String medicationId,
    this.doctorId = const Value.absent(),
    this.prescriptionType = const Value.absent(),
    required DateTime issuedDate,
    required DateTime expiryDate,
    this.totalPackages = const Value.absent(),
    this.remainingPackages = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       medicationId = Value(medicationId),
       issuedDate = Value(issuedDate),
       expiryDate = Value(expiryDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbPrescription> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? doctorId,
    Expression<String>? prescriptionType,
    Expression<DateTime>? issuedDate,
    Expression<DateTime>? expiryDate,
    Expression<int>? totalPackages,
    Expression<int>? remainingPackages,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (prescriptionType != null) 'prescription_type': prescriptionType,
      if (issuedDate != null) 'issued_date': issuedDate,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (totalPackages != null) 'total_packages': totalPackages,
      if (remainingPackages != null) 'remaining_packages': remainingPackages,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? medicationId,
    Value<String?>? doctorId,
    Value<String>? prescriptionType,
    Value<DateTime>? issuedDate,
    Value<DateTime>? expiryDate,
    Value<int>? totalPackages,
    Value<int>? remainingPackages,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PrescriptionsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      doctorId: doctorId ?? this.doctorId,
      prescriptionType: prescriptionType ?? this.prescriptionType,
      issuedDate: issuedDate ?? this.issuedDate,
      expiryDate: expiryDate ?? this.expiryDate,
      totalPackages: totalPackages ?? this.totalPackages,
      remainingPackages: remainingPackages ?? this.remainingPackages,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (prescriptionType.present) {
      map['prescription_type'] = Variable<String>(prescriptionType.value);
    }
    if (issuedDate.present) {
      map['issued_date'] = Variable<DateTime>(issuedDate.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (totalPackages.present) {
      map['total_packages'] = Variable<int>(totalPackages.value);
    }
    if (remainingPackages.present) {
      map['remaining_packages'] = Variable<int>(remainingPackages.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('doctorId: $doctorId, ')
          ..write('prescriptionType: $prescriptionType, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('totalPackages: $totalPackages, ')
          ..write('remainingPackages: $remainingPackages, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoctorsTable extends Doctors with TableInfo<$DoctorsTable, DbDoctor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _surnameMeta = const VerificationMeta(
    'surname',
  );
  @override
  late final GeneratedColumn<String> surname = GeneratedColumn<String>(
    'surname',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _specializationMeta = const VerificationMeta(
    'specialization',
  );
  @override
  late final GeneratedColumn<String> specialization = GeneratedColumn<String>(
    'specialization',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleJsonMeta = const VerificationMeta(
    'scheduleJson',
  );
  @override
  late final GeneratedColumn<String> scheduleJson = GeneratedColumn<String>(
    'schedule_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secretaryNameMeta = const VerificationMeta(
    'secretaryName',
  );
  @override
  late final GeneratedColumn<String> secretaryName = GeneratedColumn<String>(
    'secretary_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secretaryEmailMeta = const VerificationMeta(
    'secretaryEmail',
  );
  @override
  late final GeneratedColumn<String> secretaryEmail = GeneratedColumn<String>(
    'secretary_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secretaryPhoneMeta = const VerificationMeta(
    'secretaryPhone',
  );
  @override
  late final GeneratedColumn<String> secretaryPhone = GeneratedColumn<String>(
    'secretary_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secretaryScheduleJsonMeta =
      const VerificationMeta('secretaryScheduleJson');
  @override
  late final GeneratedColumn<String> secretaryScheduleJson =
      GeneratedColumn<String>(
        'secretary_schedule_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _prescriptionMessageTemplateMeta =
      const VerificationMeta('prescriptionMessageTemplate');
  @override
  late final GeneratedColumn<String> prescriptionMessageTemplate =
      GeneratedColumn<String>(
        'prescription_message_template',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    surname,
    specialization,
    email,
    phone,
    address,
    scheduleJson,
    secretaryName,
    secretaryEmail,
    secretaryPhone,
    secretaryScheduleJson,
    prescriptionMessageTemplate,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctors';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbDoctor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('surname')) {
      context.handle(
        _surnameMeta,
        surname.isAcceptableOrUnknown(data['surname']!, _surnameMeta),
      );
    }
    if (data.containsKey('specialization')) {
      context.handle(
        _specializationMeta,
        specialization.isAcceptableOrUnknown(
          data['specialization']!,
          _specializationMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('schedule_json')) {
      context.handle(
        _scheduleJsonMeta,
        scheduleJson.isAcceptableOrUnknown(
          data['schedule_json']!,
          _scheduleJsonMeta,
        ),
      );
    }
    if (data.containsKey('secretary_name')) {
      context.handle(
        _secretaryNameMeta,
        secretaryName.isAcceptableOrUnknown(
          data['secretary_name']!,
          _secretaryNameMeta,
        ),
      );
    }
    if (data.containsKey('secretary_email')) {
      context.handle(
        _secretaryEmailMeta,
        secretaryEmail.isAcceptableOrUnknown(
          data['secretary_email']!,
          _secretaryEmailMeta,
        ),
      );
    }
    if (data.containsKey('secretary_phone')) {
      context.handle(
        _secretaryPhoneMeta,
        secretaryPhone.isAcceptableOrUnknown(
          data['secretary_phone']!,
          _secretaryPhoneMeta,
        ),
      );
    }
    if (data.containsKey('secretary_schedule_json')) {
      context.handle(
        _secretaryScheduleJsonMeta,
        secretaryScheduleJson.isAcceptableOrUnknown(
          data['secretary_schedule_json']!,
          _secretaryScheduleJsonMeta,
        ),
      );
    }
    if (data.containsKey('prescription_message_template')) {
      context.handle(
        _prescriptionMessageTemplateMeta,
        prescriptionMessageTemplate.isAcceptableOrUnknown(
          data['prescription_message_template']!,
          _prescriptionMessageTemplateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbDoctor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbDoctor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      surname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}surname'],
      ),
      specialization: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialization'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      scheduleJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_json'],
      ),
      secretaryName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secretary_name'],
      ),
      secretaryEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secretary_email'],
      ),
      secretaryPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secretary_phone'],
      ),
      secretaryScheduleJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secretary_schedule_json'],
      ),
      prescriptionMessageTemplate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_message_template'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DoctorsTable createAlias(String alias) {
    return $DoctorsTable(attachedDatabase, alias);
  }
}

class DbDoctor extends DataClass implements Insertable<DbDoctor> {
  final String id;
  final String userId;
  final String name;
  final String? surname;
  final String? specialization;
  final String? email;
  final String? phone;
  final String? address;
  final String? scheduleJson;
  final String? secretaryName;
  final String? secretaryEmail;
  final String? secretaryPhone;
  final String? secretaryScheduleJson;
  final String? prescriptionMessageTemplate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbDoctor({
    required this.id,
    required this.userId,
    required this.name,
    this.surname,
    this.specialization,
    this.email,
    this.phone,
    this.address,
    this.scheduleJson,
    this.secretaryName,
    this.secretaryEmail,
    this.secretaryPhone,
    this.secretaryScheduleJson,
    this.prescriptionMessageTemplate,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || surname != null) {
      map['surname'] = Variable<String>(surname);
    }
    if (!nullToAbsent || specialization != null) {
      map['specialization'] = Variable<String>(specialization);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || scheduleJson != null) {
      map['schedule_json'] = Variable<String>(scheduleJson);
    }
    if (!nullToAbsent || secretaryName != null) {
      map['secretary_name'] = Variable<String>(secretaryName);
    }
    if (!nullToAbsent || secretaryEmail != null) {
      map['secretary_email'] = Variable<String>(secretaryEmail);
    }
    if (!nullToAbsent || secretaryPhone != null) {
      map['secretary_phone'] = Variable<String>(secretaryPhone);
    }
    if (!nullToAbsent || secretaryScheduleJson != null) {
      map['secretary_schedule_json'] = Variable<String>(secretaryScheduleJson);
    }
    if (!nullToAbsent || prescriptionMessageTemplate != null) {
      map['prescription_message_template'] = Variable<String>(
        prescriptionMessageTemplate,
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DoctorsCompanion toCompanion(bool nullToAbsent) {
    return DoctorsCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      surname: surname == null && nullToAbsent
          ? const Value.absent()
          : Value(surname),
      specialization: specialization == null && nullToAbsent
          ? const Value.absent()
          : Value(specialization),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      scheduleJson: scheduleJson == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleJson),
      secretaryName: secretaryName == null && nullToAbsent
          ? const Value.absent()
          : Value(secretaryName),
      secretaryEmail: secretaryEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(secretaryEmail),
      secretaryPhone: secretaryPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(secretaryPhone),
      secretaryScheduleJson: secretaryScheduleJson == null && nullToAbsent
          ? const Value.absent()
          : Value(secretaryScheduleJson),
      prescriptionMessageTemplate:
          prescriptionMessageTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(prescriptionMessageTemplate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbDoctor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbDoctor(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      surname: serializer.fromJson<String?>(json['surname']),
      specialization: serializer.fromJson<String?>(json['specialization']),
      email: serializer.fromJson<String?>(json['email']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      scheduleJson: serializer.fromJson<String?>(json['scheduleJson']),
      secretaryName: serializer.fromJson<String?>(json['secretaryName']),
      secretaryEmail: serializer.fromJson<String?>(json['secretaryEmail']),
      secretaryPhone: serializer.fromJson<String?>(json['secretaryPhone']),
      secretaryScheduleJson: serializer.fromJson<String?>(
        json['secretaryScheduleJson'],
      ),
      prescriptionMessageTemplate: serializer.fromJson<String?>(
        json['prescriptionMessageTemplate'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'surname': serializer.toJson<String?>(surname),
      'specialization': serializer.toJson<String?>(specialization),
      'email': serializer.toJson<String?>(email),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'scheduleJson': serializer.toJson<String?>(scheduleJson),
      'secretaryName': serializer.toJson<String?>(secretaryName),
      'secretaryEmail': serializer.toJson<String?>(secretaryEmail),
      'secretaryPhone': serializer.toJson<String?>(secretaryPhone),
      'secretaryScheduleJson': serializer.toJson<String?>(
        secretaryScheduleJson,
      ),
      'prescriptionMessageTemplate': serializer.toJson<String?>(
        prescriptionMessageTemplate,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbDoctor copyWith({
    String? id,
    String? userId,
    String? name,
    Value<String?> surname = const Value.absent(),
    Value<String?> specialization = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> scheduleJson = const Value.absent(),
    Value<String?> secretaryName = const Value.absent(),
    Value<String?> secretaryEmail = const Value.absent(),
    Value<String?> secretaryPhone = const Value.absent(),
    Value<String?> secretaryScheduleJson = const Value.absent(),
    Value<String?> prescriptionMessageTemplate = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbDoctor(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    surname: surname.present ? surname.value : this.surname,
    specialization: specialization.present
        ? specialization.value
        : this.specialization,
    email: email.present ? email.value : this.email,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    scheduleJson: scheduleJson.present ? scheduleJson.value : this.scheduleJson,
    secretaryName: secretaryName.present
        ? secretaryName.value
        : this.secretaryName,
    secretaryEmail: secretaryEmail.present
        ? secretaryEmail.value
        : this.secretaryEmail,
    secretaryPhone: secretaryPhone.present
        ? secretaryPhone.value
        : this.secretaryPhone,
    secretaryScheduleJson: secretaryScheduleJson.present
        ? secretaryScheduleJson.value
        : this.secretaryScheduleJson,
    prescriptionMessageTemplate: prescriptionMessageTemplate.present
        ? prescriptionMessageTemplate.value
        : this.prescriptionMessageTemplate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbDoctor copyWithCompanion(DoctorsCompanion data) {
    return DbDoctor(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      surname: data.surname.present ? data.surname.value : this.surname,
      specialization: data.specialization.present
          ? data.specialization.value
          : this.specialization,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      scheduleJson: data.scheduleJson.present
          ? data.scheduleJson.value
          : this.scheduleJson,
      secretaryName: data.secretaryName.present
          ? data.secretaryName.value
          : this.secretaryName,
      secretaryEmail: data.secretaryEmail.present
          ? data.secretaryEmail.value
          : this.secretaryEmail,
      secretaryPhone: data.secretaryPhone.present
          ? data.secretaryPhone.value
          : this.secretaryPhone,
      secretaryScheduleJson: data.secretaryScheduleJson.present
          ? data.secretaryScheduleJson.value
          : this.secretaryScheduleJson,
      prescriptionMessageTemplate: data.prescriptionMessageTemplate.present
          ? data.prescriptionMessageTemplate.value
          : this.prescriptionMessageTemplate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbDoctor(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('surname: $surname, ')
          ..write('specialization: $specialization, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('scheduleJson: $scheduleJson, ')
          ..write('secretaryName: $secretaryName, ')
          ..write('secretaryEmail: $secretaryEmail, ')
          ..write('secretaryPhone: $secretaryPhone, ')
          ..write('secretaryScheduleJson: $secretaryScheduleJson, ')
          ..write('prescriptionMessageTemplate: $prescriptionMessageTemplate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    surname,
    specialization,
    email,
    phone,
    address,
    scheduleJson,
    secretaryName,
    secretaryEmail,
    secretaryPhone,
    secretaryScheduleJson,
    prescriptionMessageTemplate,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbDoctor &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.surname == this.surname &&
          other.specialization == this.specialization &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.scheduleJson == this.scheduleJson &&
          other.secretaryName == this.secretaryName &&
          other.secretaryEmail == this.secretaryEmail &&
          other.secretaryPhone == this.secretaryPhone &&
          other.secretaryScheduleJson == this.secretaryScheduleJson &&
          other.prescriptionMessageTemplate ==
              this.prescriptionMessageTemplate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DoctorsCompanion extends UpdateCompanion<DbDoctor> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String?> surname;
  final Value<String?> specialization;
  final Value<String?> email;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> scheduleJson;
  final Value<String?> secretaryName;
  final Value<String?> secretaryEmail;
  final Value<String?> secretaryPhone;
  final Value<String?> secretaryScheduleJson;
  final Value<String?> prescriptionMessageTemplate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DoctorsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.surname = const Value.absent(),
    this.specialization = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.scheduleJson = const Value.absent(),
    this.secretaryName = const Value.absent(),
    this.secretaryEmail = const Value.absent(),
    this.secretaryPhone = const Value.absent(),
    this.secretaryScheduleJson = const Value.absent(),
    this.prescriptionMessageTemplate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoctorsCompanion.insert({
    required String id,
    required String userId,
    required String name,
    this.surname = const Value.absent(),
    this.specialization = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.scheduleJson = const Value.absent(),
    this.secretaryName = const Value.absent(),
    this.secretaryEmail = const Value.absent(),
    this.secretaryPhone = const Value.absent(),
    this.secretaryScheduleJson = const Value.absent(),
    this.prescriptionMessageTemplate = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbDoctor> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? surname,
    Expression<String>? specialization,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? scheduleJson,
    Expression<String>? secretaryName,
    Expression<String>? secretaryEmail,
    Expression<String>? secretaryPhone,
    Expression<String>? secretaryScheduleJson,
    Expression<String>? prescriptionMessageTemplate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (surname != null) 'surname': surname,
      if (specialization != null) 'specialization': specialization,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (scheduleJson != null) 'schedule_json': scheduleJson,
      if (secretaryName != null) 'secretary_name': secretaryName,
      if (secretaryEmail != null) 'secretary_email': secretaryEmail,
      if (secretaryPhone != null) 'secretary_phone': secretaryPhone,
      if (secretaryScheduleJson != null)
        'secretary_schedule_json': secretaryScheduleJson,
      if (prescriptionMessageTemplate != null)
        'prescription_message_template': prescriptionMessageTemplate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoctorsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String?>? surname,
    Value<String?>? specialization,
    Value<String?>? email,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? scheduleJson,
    Value<String?>? secretaryName,
    Value<String?>? secretaryEmail,
    Value<String?>? secretaryPhone,
    Value<String?>? secretaryScheduleJson,
    Value<String?>? prescriptionMessageTemplate,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DoctorsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      surname: surname ?? this.surname,
      specialization: specialization ?? this.specialization,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      scheduleJson: scheduleJson ?? this.scheduleJson,
      secretaryName: secretaryName ?? this.secretaryName,
      secretaryEmail: secretaryEmail ?? this.secretaryEmail,
      secretaryPhone: secretaryPhone ?? this.secretaryPhone,
      secretaryScheduleJson:
          secretaryScheduleJson ?? this.secretaryScheduleJson,
      prescriptionMessageTemplate:
          prescriptionMessageTemplate ?? this.prescriptionMessageTemplate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (surname.present) {
      map['surname'] = Variable<String>(surname.value);
    }
    if (specialization.present) {
      map['specialization'] = Variable<String>(specialization.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (scheduleJson.present) {
      map['schedule_json'] = Variable<String>(scheduleJson.value);
    }
    if (secretaryName.present) {
      map['secretary_name'] = Variable<String>(secretaryName.value);
    }
    if (secretaryEmail.present) {
      map['secretary_email'] = Variable<String>(secretaryEmail.value);
    }
    if (secretaryPhone.present) {
      map['secretary_phone'] = Variable<String>(secretaryPhone.value);
    }
    if (secretaryScheduleJson.present) {
      map['secretary_schedule_json'] = Variable<String>(
        secretaryScheduleJson.value,
      );
    }
    if (prescriptionMessageTemplate.present) {
      map['prescription_message_template'] = Variable<String>(
        prescriptionMessageTemplate.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('surname: $surname, ')
          ..write('specialization: $specialization, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('scheduleJson: $scheduleJson, ')
          ..write('secretaryName: $secretaryName, ')
          ..write('secretaryEmail: $secretaryEmail, ')
          ..write('secretaryPhone: $secretaryPhone, ')
          ..write('secretaryScheduleJson: $secretaryScheduleJson, ')
          ..write('prescriptionMessageTemplate: $prescriptionMessageTemplate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseEventsTable extends DoseEvents
    with TableInfo<$DoseEventsTable, DbDoseEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosingScheduleIdMeta = const VerificationMeta(
    'dosingScheduleId',
  );
  @override
  late final GeneratedColumn<String> dosingScheduleId = GeneratedColumn<String>(
    'dosing_schedule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _snoozeCountMeta = const VerificationMeta(
    'snoozeCount',
  );
  @override
  late final GeneratedColumn<int> snoozeCount = GeneratedColumn<int>(
    'snooze_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actorUserIdMeta = const VerificationMeta(
    'actorUserId',
  );
  @override
  late final GeneratedColumn<String> actorUserId = GeneratedColumn<String>(
    'actor_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actorDeviceIdMeta = const VerificationMeta(
    'actorDeviceId',
  );
  @override
  late final GeneratedColumn<String> actorDeviceId = GeneratedColumn<String>(
    'actor_device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbDoseEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('dosing_schedule_id')) {
      context.handle(
        _dosingScheduleIdMeta,
        dosingScheduleId.isAcceptableOrUnknown(
          data['dosing_schedule_id']!,
          _dosingScheduleIdMeta,
        ),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('snooze_count')) {
      context.handle(
        _snoozeCountMeta,
        snoozeCount.isAcceptableOrUnknown(
          data['snooze_count']!,
          _snoozeCountMeta,
        ),
      );
    }
    if (data.containsKey('actor_user_id')) {
      context.handle(
        _actorUserIdMeta,
        actorUserId.isAcceptableOrUnknown(
          data['actor_user_id']!,
          _actorUserIdMeta,
        ),
      );
    }
    if (data.containsKey('actor_device_id')) {
      context.handle(
        _actorDeviceIdMeta,
        actorDeviceId.isAcceptableOrUnknown(
          data['actor_device_id']!,
          _actorDeviceIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbDoseEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbDoseEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      dosingScheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosing_schedule_id'],
      ),
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      snoozeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snooze_count'],
      )!,
      actorUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_user_id'],
      ),
      actorDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_device_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DoseEventsTable createAlias(String alias) {
    return $DoseEventsTable(attachedDatabase, alias);
  }
}

class DbDoseEvent extends DataClass implements Insertable<DbDoseEvent> {
  final String id;
  final String medicationId;
  final String? dosingScheduleId;
  final String profileId;
  final DateTime dueAt;
  final DateTime? takenAt;
  final String status;
  final int snoozeCount;
  final String? actorUserId;
  final String? actorDeviceId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbDoseEvent({
    required this.id,
    required this.medicationId,
    this.dosingScheduleId,
    required this.profileId,
    required this.dueAt,
    this.takenAt,
    required this.status,
    required this.snoozeCount,
    this.actorUserId,
    this.actorDeviceId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    if (!nullToAbsent || dosingScheduleId != null) {
      map['dosing_schedule_id'] = Variable<String>(dosingScheduleId);
    }
    map['profile_id'] = Variable<String>(profileId);
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<DateTime>(takenAt);
    }
    map['status'] = Variable<String>(status);
    map['snooze_count'] = Variable<int>(snoozeCount);
    if (!nullToAbsent || actorUserId != null) {
      map['actor_user_id'] = Variable<String>(actorUserId);
    }
    if (!nullToAbsent || actorDeviceId != null) {
      map['actor_device_id'] = Variable<String>(actorDeviceId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DoseEventsCompanion toCompanion(bool nullToAbsent) {
    return DoseEventsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      dosingScheduleId: dosingScheduleId == null && nullToAbsent
          ? const Value.absent()
          : Value(dosingScheduleId),
      profileId: Value(profileId),
      dueAt: Value(dueAt),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      status: Value(status),
      snoozeCount: Value(snoozeCount),
      actorUserId: actorUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(actorUserId),
      actorDeviceId: actorDeviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(actorDeviceId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbDoseEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbDoseEvent(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      dosingScheduleId: serializer.fromJson<String?>(json['dosingScheduleId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      takenAt: serializer.fromJson<DateTime?>(json['takenAt']),
      status: serializer.fromJson<String>(json['status']),
      snoozeCount: serializer.fromJson<int>(json['snoozeCount']),
      actorUserId: serializer.fromJson<String?>(json['actorUserId']),
      actorDeviceId: serializer.fromJson<String?>(json['actorDeviceId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'dosingScheduleId': serializer.toJson<String?>(dosingScheduleId),
      'profileId': serializer.toJson<String>(profileId),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'takenAt': serializer.toJson<DateTime?>(takenAt),
      'status': serializer.toJson<String>(status),
      'snoozeCount': serializer.toJson<int>(snoozeCount),
      'actorUserId': serializer.toJson<String?>(actorUserId),
      'actorDeviceId': serializer.toJson<String?>(actorDeviceId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbDoseEvent copyWith({
    String? id,
    String? medicationId,
    Value<String?> dosingScheduleId = const Value.absent(),
    String? profileId,
    DateTime? dueAt,
    Value<DateTime?> takenAt = const Value.absent(),
    String? status,
    int? snoozeCount,
    Value<String?> actorUserId = const Value.absent(),
    Value<String?> actorDeviceId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbDoseEvent(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    dosingScheduleId: dosingScheduleId.present
        ? dosingScheduleId.value
        : this.dosingScheduleId,
    profileId: profileId ?? this.profileId,
    dueAt: dueAt ?? this.dueAt,
    takenAt: takenAt.present ? takenAt.value : this.takenAt,
    status: status ?? this.status,
    snoozeCount: snoozeCount ?? this.snoozeCount,
    actorUserId: actorUserId.present ? actorUserId.value : this.actorUserId,
    actorDeviceId: actorDeviceId.present
        ? actorDeviceId.value
        : this.actorDeviceId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbDoseEvent copyWithCompanion(DoseEventsCompanion data) {
    return DbDoseEvent(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      dosingScheduleId: data.dosingScheduleId.present
          ? data.dosingScheduleId.value
          : this.dosingScheduleId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      status: data.status.present ? data.status.value : this.status,
      snoozeCount: data.snoozeCount.present
          ? data.snoozeCount.value
          : this.snoozeCount,
      actorUserId: data.actorUserId.present
          ? data.actorUserId.value
          : this.actorUserId,
      actorDeviceId: data.actorDeviceId.present
          ? data.actorDeviceId.value
          : this.actorDeviceId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbDoseEvent(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('dosingScheduleId: $dosingScheduleId, ')
          ..write('profileId: $profileId, ')
          ..write('dueAt: $dueAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('status: $status, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('actorUserId: $actorUserId, ')
          ..write('actorDeviceId: $actorDeviceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbDoseEvent &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.dosingScheduleId == this.dosingScheduleId &&
          other.profileId == this.profileId &&
          other.dueAt == this.dueAt &&
          other.takenAt == this.takenAt &&
          other.status == this.status &&
          other.snoozeCount == this.snoozeCount &&
          other.actorUserId == this.actorUserId &&
          other.actorDeviceId == this.actorDeviceId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DoseEventsCompanion extends UpdateCompanion<DbDoseEvent> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String?> dosingScheduleId;
  final Value<String> profileId;
  final Value<DateTime> dueAt;
  final Value<DateTime?> takenAt;
  final Value<String> status;
  final Value<int> snoozeCount;
  final Value<String?> actorUserId;
  final Value<String?> actorDeviceId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DoseEventsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.dosingScheduleId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.status = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.actorUserId = const Value.absent(),
    this.actorDeviceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseEventsCompanion.insert({
    required String id,
    required String medicationId,
    this.dosingScheduleId = const Value.absent(),
    required String profileId,
    required DateTime dueAt,
    this.takenAt = const Value.absent(),
    this.status = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.actorUserId = const Value.absent(),
    this.actorDeviceId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       medicationId = Value(medicationId),
       profileId = Value(profileId),
       dueAt = Value(dueAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbDoseEvent> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? dosingScheduleId,
    Expression<String>? profileId,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? takenAt,
    Expression<String>? status,
    Expression<int>? snoozeCount,
    Expression<String>? actorUserId,
    Expression<String>? actorDeviceId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (dosingScheduleId != null) 'dosing_schedule_id': dosingScheduleId,
      if (profileId != null) 'profile_id': profileId,
      if (dueAt != null) 'due_at': dueAt,
      if (takenAt != null) 'taken_at': takenAt,
      if (status != null) 'status': status,
      if (snoozeCount != null) 'snooze_count': snoozeCount,
      if (actorUserId != null) 'actor_user_id': actorUserId,
      if (actorDeviceId != null) 'actor_device_id': actorDeviceId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? medicationId,
    Value<String?>? dosingScheduleId,
    Value<String>? profileId,
    Value<DateTime>? dueAt,
    Value<DateTime?>? takenAt,
    Value<String>? status,
    Value<int>? snoozeCount,
    Value<String?>? actorUserId,
    Value<String?>? actorDeviceId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DoseEventsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      dosingScheduleId: dosingScheduleId ?? this.dosingScheduleId,
      profileId: profileId ?? this.profileId,
      dueAt: dueAt ?? this.dueAt,
      takenAt: takenAt ?? this.takenAt,
      status: status ?? this.status,
      snoozeCount: snoozeCount ?? this.snoozeCount,
      actorUserId: actorUserId ?? this.actorUserId,
      actorDeviceId: actorDeviceId ?? this.actorDeviceId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (dosingScheduleId.present) {
      map['dosing_schedule_id'] = Variable<String>(dosingScheduleId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (snoozeCount.present) {
      map['snooze_count'] = Variable<int>(snoozeCount.value);
    }
    if (actorUserId.present) {
      map['actor_user_id'] = Variable<String>(actorUserId.value);
    }
    if (actorDeviceId.present) {
      map['actor_device_id'] = Variable<String>(actorDeviceId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseEventsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('dosingScheduleId: $dosingScheduleId, ')
          ..write('profileId: $profileId, ')
          ..write('dueAt: $dueAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('status: $status, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('actorUserId: $actorUserId, ')
          ..write('actorDeviceId: $actorDeviceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTableTable extends UserSettingsTable
    with TableInfo<$UserSettingsTableTable, DbUserSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catalogCountryMeta = const VerificationMeta(
    'catalogCountry',
  );
  @override
  late final GeneratedColumn<String> catalogCountry = GeneratedColumn<String>(
    'catalog_country',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('it'),
  );
  static const VerificationMeta _defaultRefillThresholdMeta =
      const VerificationMeta('defaultRefillThreshold');
  @override
  late final GeneratedColumn<int> defaultRefillThreshold = GeneratedColumn<int>(
    'default_refill_threshold',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _defaultTrackingModeMeta =
      const VerificationMeta('defaultTrackingMode');
  @override
  late final GeneratedColumn<String> defaultTrackingMode =
      GeneratedColumn<String>(
        'default_tracking_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('passive'),
      );
  static const VerificationMeta _defaultSnoozeMinutesMeta =
      const VerificationMeta('defaultSnoozeMinutes');
  @override
  late final GeneratedColumn<int> defaultSnoozeMinutes = GeneratedColumn<int>(
    'default_snooze_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _graceMinutesMeta = const VerificationMeta(
    'graceMinutes',
  );
  @override
  late final GeneratedColumn<int> graceMinutes = GeneratedColumn<int>(
    'grace_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(120),
  );
  static const VerificationMeta _notifyCaregiversMeta = const VerificationMeta(
    'notifyCaregivers',
  );
  @override
  late final GeneratedColumn<bool> notifyCaregivers = GeneratedColumn<bool>(
    'notify_caregivers',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_caregivers" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    catalogCountry,
    defaultRefillThreshold,
    defaultTrackingMode,
    defaultSnoozeMinutes,
    graceMinutes,
    notifyCaregivers,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbUserSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('catalog_country')) {
      context.handle(
        _catalogCountryMeta,
        catalogCountry.isAcceptableOrUnknown(
          data['catalog_country']!,
          _catalogCountryMeta,
        ),
      );
    }
    if (data.containsKey('default_refill_threshold')) {
      context.handle(
        _defaultRefillThresholdMeta,
        defaultRefillThreshold.isAcceptableOrUnknown(
          data['default_refill_threshold']!,
          _defaultRefillThresholdMeta,
        ),
      );
    }
    if (data.containsKey('default_tracking_mode')) {
      context.handle(
        _defaultTrackingModeMeta,
        defaultTrackingMode.isAcceptableOrUnknown(
          data['default_tracking_mode']!,
          _defaultTrackingModeMeta,
        ),
      );
    }
    if (data.containsKey('default_snooze_minutes')) {
      context.handle(
        _defaultSnoozeMinutesMeta,
        defaultSnoozeMinutes.isAcceptableOrUnknown(
          data['default_snooze_minutes']!,
          _defaultSnoozeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('grace_minutes')) {
      context.handle(
        _graceMinutesMeta,
        graceMinutes.isAcceptableOrUnknown(
          data['grace_minutes']!,
          _graceMinutesMeta,
        ),
      );
    }
    if (data.containsKey('notify_caregivers')) {
      context.handle(
        _notifyCaregiversMeta,
        notifyCaregivers.isAcceptableOrUnknown(
          data['notify_caregivers']!,
          _notifyCaregiversMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  DbUserSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbUserSettings(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      catalogCountry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_country'],
      )!,
      defaultRefillThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_refill_threshold'],
      )!,
      defaultTrackingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_tracking_mode'],
      )!,
      defaultSnoozeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_snooze_minutes'],
      )!,
      graceMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grace_minutes'],
      )!,
      notifyCaregivers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_caregivers'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserSettingsTableTable createAlias(String alias) {
    return $UserSettingsTableTable(attachedDatabase, alias);
  }
}

class DbUserSettings extends DataClass implements Insertable<DbUserSettings> {
  final String userId;
  final String catalogCountry;
  final int defaultRefillThreshold;
  final String defaultTrackingMode;
  final int defaultSnoozeMinutes;
  final int graceMinutes;
  final bool notifyCaregivers;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DbUserSettings({
    required this.userId,
    required this.catalogCountry,
    required this.defaultRefillThreshold,
    required this.defaultTrackingMode,
    required this.defaultSnoozeMinutes,
    required this.graceMinutes,
    required this.notifyCaregivers,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['catalog_country'] = Variable<String>(catalogCountry);
    map['default_refill_threshold'] = Variable<int>(defaultRefillThreshold);
    map['default_tracking_mode'] = Variable<String>(defaultTrackingMode);
    map['default_snooze_minutes'] = Variable<int>(defaultSnoozeMinutes);
    map['grace_minutes'] = Variable<int>(graceMinutes);
    map['notify_caregivers'] = Variable<bool>(notifyCaregivers);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsTableCompanion(
      userId: Value(userId),
      catalogCountry: Value(catalogCountry),
      defaultRefillThreshold: Value(defaultRefillThreshold),
      defaultTrackingMode: Value(defaultTrackingMode),
      defaultSnoozeMinutes: Value(defaultSnoozeMinutes),
      graceMinutes: Value(graceMinutes),
      notifyCaregivers: Value(notifyCaregivers),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DbUserSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbUserSettings(
      userId: serializer.fromJson<String>(json['userId']),
      catalogCountry: serializer.fromJson<String>(json['catalogCountry']),
      defaultRefillThreshold: serializer.fromJson<int>(
        json['defaultRefillThreshold'],
      ),
      defaultTrackingMode: serializer.fromJson<String>(
        json['defaultTrackingMode'],
      ),
      defaultSnoozeMinutes: serializer.fromJson<int>(
        json['defaultSnoozeMinutes'],
      ),
      graceMinutes: serializer.fromJson<int>(json['graceMinutes']),
      notifyCaregivers: serializer.fromJson<bool>(json['notifyCaregivers']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'catalogCountry': serializer.toJson<String>(catalogCountry),
      'defaultRefillThreshold': serializer.toJson<int>(defaultRefillThreshold),
      'defaultTrackingMode': serializer.toJson<String>(defaultTrackingMode),
      'defaultSnoozeMinutes': serializer.toJson<int>(defaultSnoozeMinutes),
      'graceMinutes': serializer.toJson<int>(graceMinutes),
      'notifyCaregivers': serializer.toJson<bool>(notifyCaregivers),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DbUserSettings copyWith({
    String? userId,
    String? catalogCountry,
    int? defaultRefillThreshold,
    String? defaultTrackingMode,
    int? defaultSnoozeMinutes,
    int? graceMinutes,
    bool? notifyCaregivers,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DbUserSettings(
    userId: userId ?? this.userId,
    catalogCountry: catalogCountry ?? this.catalogCountry,
    defaultRefillThreshold:
        defaultRefillThreshold ?? this.defaultRefillThreshold,
    defaultTrackingMode: defaultTrackingMode ?? this.defaultTrackingMode,
    defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
    graceMinutes: graceMinutes ?? this.graceMinutes,
    notifyCaregivers: notifyCaregivers ?? this.notifyCaregivers,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DbUserSettings copyWithCompanion(UserSettingsTableCompanion data) {
    return DbUserSettings(
      userId: data.userId.present ? data.userId.value : this.userId,
      catalogCountry: data.catalogCountry.present
          ? data.catalogCountry.value
          : this.catalogCountry,
      defaultRefillThreshold: data.defaultRefillThreshold.present
          ? data.defaultRefillThreshold.value
          : this.defaultRefillThreshold,
      defaultTrackingMode: data.defaultTrackingMode.present
          ? data.defaultTrackingMode.value
          : this.defaultTrackingMode,
      defaultSnoozeMinutes: data.defaultSnoozeMinutes.present
          ? data.defaultSnoozeMinutes.value
          : this.defaultSnoozeMinutes,
      graceMinutes: data.graceMinutes.present
          ? data.graceMinutes.value
          : this.graceMinutes,
      notifyCaregivers: data.notifyCaregivers.present
          ? data.notifyCaregivers.value
          : this.notifyCaregivers,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbUserSettings(')
          ..write('userId: $userId, ')
          ..write('catalogCountry: $catalogCountry, ')
          ..write('defaultRefillThreshold: $defaultRefillThreshold, ')
          ..write('defaultTrackingMode: $defaultTrackingMode, ')
          ..write('defaultSnoozeMinutes: $defaultSnoozeMinutes, ')
          ..write('graceMinutes: $graceMinutes, ')
          ..write('notifyCaregivers: $notifyCaregivers, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbUserSettings &&
          other.userId == this.userId &&
          other.catalogCountry == this.catalogCountry &&
          other.defaultRefillThreshold == this.defaultRefillThreshold &&
          other.defaultTrackingMode == this.defaultTrackingMode &&
          other.defaultSnoozeMinutes == this.defaultSnoozeMinutes &&
          other.graceMinutes == this.graceMinutes &&
          other.notifyCaregivers == this.notifyCaregivers &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserSettingsTableCompanion extends UpdateCompanion<DbUserSettings> {
  final Value<String> userId;
  final Value<String> catalogCountry;
  final Value<int> defaultRefillThreshold;
  final Value<String> defaultTrackingMode;
  final Value<int> defaultSnoozeMinutes;
  final Value<int> graceMinutes;
  final Value<bool> notifyCaregivers;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserSettingsTableCompanion({
    this.userId = const Value.absent(),
    this.catalogCountry = const Value.absent(),
    this.defaultRefillThreshold = const Value.absent(),
    this.defaultTrackingMode = const Value.absent(),
    this.defaultSnoozeMinutes = const Value.absent(),
    this.graceMinutes = const Value.absent(),
    this.notifyCaregivers = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsTableCompanion.insert({
    required String userId,
    this.catalogCountry = const Value.absent(),
    this.defaultRefillThreshold = const Value.absent(),
    this.defaultTrackingMode = const Value.absent(),
    this.defaultSnoozeMinutes = const Value.absent(),
    this.graceMinutes = const Value.absent(),
    this.notifyCaregivers = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DbUserSettings> custom({
    Expression<String>? userId,
    Expression<String>? catalogCountry,
    Expression<int>? defaultRefillThreshold,
    Expression<String>? defaultTrackingMode,
    Expression<int>? defaultSnoozeMinutes,
    Expression<int>? graceMinutes,
    Expression<bool>? notifyCaregivers,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (catalogCountry != null) 'catalog_country': catalogCountry,
      if (defaultRefillThreshold != null)
        'default_refill_threshold': defaultRefillThreshold,
      if (defaultTrackingMode != null)
        'default_tracking_mode': defaultTrackingMode,
      if (defaultSnoozeMinutes != null)
        'default_snooze_minutes': defaultSnoozeMinutes,
      if (graceMinutes != null) 'grace_minutes': graceMinutes,
      if (notifyCaregivers != null) 'notify_caregivers': notifyCaregivers,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? catalogCountry,
    Value<int>? defaultRefillThreshold,
    Value<String>? defaultTrackingMode,
    Value<int>? defaultSnoozeMinutes,
    Value<int>? graceMinutes,
    Value<bool>? notifyCaregivers,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsTableCompanion(
      userId: userId ?? this.userId,
      catalogCountry: catalogCountry ?? this.catalogCountry,
      defaultRefillThreshold:
          defaultRefillThreshold ?? this.defaultRefillThreshold,
      defaultTrackingMode: defaultTrackingMode ?? this.defaultTrackingMode,
      defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
      graceMinutes: graceMinutes ?? this.graceMinutes,
      notifyCaregivers: notifyCaregivers ?? this.notifyCaregivers,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (catalogCountry.present) {
      map['catalog_country'] = Variable<String>(catalogCountry.value);
    }
    if (defaultRefillThreshold.present) {
      map['default_refill_threshold'] = Variable<int>(
        defaultRefillThreshold.value,
      );
    }
    if (defaultTrackingMode.present) {
      map['default_tracking_mode'] = Variable<String>(
        defaultTrackingMode.value,
      );
    }
    if (defaultSnoozeMinutes.present) {
      map['default_snooze_minutes'] = Variable<int>(defaultSnoozeMinutes.value);
    }
    if (graceMinutes.present) {
      map['grace_minutes'] = Variable<int>(graceMinutes.value);
    }
    if (notifyCaregivers.present) {
      map['notify_caregivers'] = Variable<bool>(notifyCaregivers.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableCompanion(')
          ..write('userId: $userId, ')
          ..write('catalogCountry: $catalogCountry, ')
          ..write('defaultRefillThreshold: $defaultRefillThreshold, ')
          ..write('defaultTrackingMode: $defaultTrackingMode, ')
          ..write('defaultSnoozeMinutes: $defaultSnoozeMinutes, ')
          ..write('graceMinutes: $graceMinutes, ')
          ..write('notifyCaregivers: $notifyCaregivers, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $DosingSchedulesTable dosingSchedules = $DosingSchedulesTable(
    this,
  );
  late final $SuppliesTable supplies = $SuppliesTable(this);
  late final $PrescriptionsTable prescriptions = $PrescriptionsTable(this);
  late final $DoctorsTable doctors = $DoctorsTable(this);
  late final $DoseEventsTable doseEvents = $DoseEventsTable(this);
  late final $UserSettingsTableTable userSettingsTable =
      $UserSettingsTableTable(this);
  late final ProfileDao profileDao = ProfileDao(this as AppDatabase);
  late final MedicationDao medicationDao = MedicationDao(this as AppDatabase);
  late final DoctorDao doctorDao = DoctorDao(this as AppDatabase);
  late final DoseEventDao doseEventDao = DoseEventDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    medications,
    dosingSchedules,
    supplies,
    prescriptions,
    doctors,
    doseEvents,
    userSettingsTable,
  ];
}

typedef $$ProfilesTableCreateCompanionBuilder =
    ProfilesCompanion Function({
      required String id,
      required String userId,
      Value<String> profileType,
      required String displayName,
      Value<DateTime?> birthDate,
      Value<String?> color,
      Value<String?> emoji,
      Value<String?> parentUserId,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ProfilesTableUpdateCompanionBuilder =
    ProfilesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> profileType,
      Value<String> displayName,
      Value<DateTime?> birthDate,
      Value<String?> color,
      Value<String?> emoji,
      Value<String?> parentUserId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileType => $composableBuilder(
    column: $table.profileType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentUserId => $composableBuilder(
    column: $table.parentUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileType => $composableBuilder(
    column: $table.profileType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentUserId => $composableBuilder(
    column: $table.parentUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get profileType => $composableBuilder(
    column: $table.profileType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get parentUserId => $composableBuilder(
    column: $table.parentUserId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          DbProfile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (DbProfile, BaseReferences<_$AppDatabase, $ProfilesTable, DbProfile>),
          DbProfile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> profileType = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> emoji = const Value.absent(),
                Value<String?> parentUserId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                userId: userId,
                profileType: profileType,
                displayName: displayName,
                birthDate: birthDate,
                color: color,
                emoji: emoji,
                parentUserId: parentUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String> profileType = const Value.absent(),
                required String displayName,
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> emoji = const Value.absent(),
                Value<String?> parentUserId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                userId: userId,
                profileType: profileType,
                displayName: displayName,
                birthDate: birthDate,
                color: color,
                emoji: emoji,
                parentUserId: parentUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      DbProfile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (DbProfile, BaseReferences<_$AppDatabase, $ProfilesTable, DbProfile>),
      DbProfile,
      PrefetchHooks Function()
    >;
typedef $$MedicationsTableCreateCompanionBuilder =
    MedicationsCompanion Function({
      required String id,
      required String profileId,
      Value<String?> catalogProductKey,
      Value<String?> catalogCountry,
      required String name,
      Value<String?> principle,
      Value<String?> color,
      Value<String> category,
      Value<String> trackingMode,
      Value<bool> requiresPrescription,
      Value<bool> isPaused,
      Value<bool> isArchived,
      Value<bool> sharedWithCaregiver,
      Value<String?> imageUrl,
      Value<String?> notes,
      Value<String?> catalogSnapshot,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MedicationsTableUpdateCompanionBuilder =
    MedicationsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String?> catalogProductKey,
      Value<String?> catalogCountry,
      Value<String> name,
      Value<String?> principle,
      Value<String?> color,
      Value<String> category,
      Value<String> trackingMode,
      Value<bool> requiresPrescription,
      Value<bool> isPaused,
      Value<bool> isArchived,
      Value<bool> sharedWithCaregiver,
      Value<String?> imageUrl,
      Value<String?> notes,
      Value<String?> catalogSnapshot,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catalogProductKey => $composableBuilder(
    column: $table.catalogProductKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get principle => $composableBuilder(
    column: $table.principle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresPrescription => $composableBuilder(
    column: $table.requiresPrescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPaused => $composableBuilder(
    column: $table.isPaused,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sharedWithCaregiver => $composableBuilder(
    column: $table.sharedWithCaregiver,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catalogSnapshot => $composableBuilder(
    column: $table.catalogSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catalogProductKey => $composableBuilder(
    column: $table.catalogProductKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get principle => $composableBuilder(
    column: $table.principle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresPrescription => $composableBuilder(
    column: $table.requiresPrescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPaused => $composableBuilder(
    column: $table.isPaused,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sharedWithCaregiver => $composableBuilder(
    column: $table.sharedWithCaregiver,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catalogSnapshot => $composableBuilder(
    column: $table.catalogSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get catalogProductKey => $composableBuilder(
    column: $table.catalogProductKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get principle =>
      $composableBuilder(column: $table.principle, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiresPrescription => $composableBuilder(
    column: $table.requiresPrescription,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPaused =>
      $composableBuilder(column: $table.isPaused, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sharedWithCaregiver => $composableBuilder(
    column: $table.sharedWithCaregiver,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get catalogSnapshot => $composableBuilder(
    column: $table.catalogSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MedicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTable,
          DbMedication,
          $$MedicationsTableFilterComposer,
          $$MedicationsTableOrderingComposer,
          $$MedicationsTableAnnotationComposer,
          $$MedicationsTableCreateCompanionBuilder,
          $$MedicationsTableUpdateCompanionBuilder,
          (
            DbMedication,
            BaseReferences<_$AppDatabase, $MedicationsTable, DbMedication>,
          ),
          DbMedication,
          PrefetchHooks Function()
        > {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String?> catalogProductKey = const Value.absent(),
                Value<String?> catalogCountry = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> principle = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<bool> requiresPrescription = const Value.absent(),
                Value<bool> isPaused = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<bool> sharedWithCaregiver = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> catalogSnapshot = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion(
                id: id,
                profileId: profileId,
                catalogProductKey: catalogProductKey,
                catalogCountry: catalogCountry,
                name: name,
                principle: principle,
                color: color,
                category: category,
                trackingMode: trackingMode,
                requiresPrescription: requiresPrescription,
                isPaused: isPaused,
                isArchived: isArchived,
                sharedWithCaregiver: sharedWithCaregiver,
                imageUrl: imageUrl,
                notes: notes,
                catalogSnapshot: catalogSnapshot,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                Value<String?> catalogProductKey = const Value.absent(),
                Value<String?> catalogCountry = const Value.absent(),
                required String name,
                Value<String?> principle = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<bool> requiresPrescription = const Value.absent(),
                Value<bool> isPaused = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<bool> sharedWithCaregiver = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> catalogSnapshot = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion.insert(
                id: id,
                profileId: profileId,
                catalogProductKey: catalogProductKey,
                catalogCountry: catalogCountry,
                name: name,
                principle: principle,
                color: color,
                category: category,
                trackingMode: trackingMode,
                requiresPrescription: requiresPrescription,
                isPaused: isPaused,
                isArchived: isArchived,
                sharedWithCaregiver: sharedWithCaregiver,
                imageUrl: imageUrl,
                notes: notes,
                catalogSnapshot: catalogSnapshot,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTable,
      DbMedication,
      $$MedicationsTableFilterComposer,
      $$MedicationsTableOrderingComposer,
      $$MedicationsTableAnnotationComposer,
      $$MedicationsTableCreateCompanionBuilder,
      $$MedicationsTableUpdateCompanionBuilder,
      (
        DbMedication,
        BaseReferences<_$AppDatabase, $MedicationsTable, DbMedication>,
      ),
      DbMedication,
      PrefetchHooks Function()
    >;
typedef $$DosingSchedulesTableCreateCompanionBuilder =
    DosingSchedulesCompanion Function({
      required String id,
      required String medicationId,
      Value<String> scheduleType,
      Value<String> times,
      Value<double> pillsPerDose,
      Value<int?> maxPerDay,
      Value<int?> minIntervalHours,
      Value<String?> condition,
      Value<int?> cycleDays,
      Value<DateTime?> cycleStartDate,
      Value<String?> taperingSteps,
      Value<String?> rrule,
      Value<bool> isActive,
      Value<String> importance,
      Value<String> notificationLevel,
      Value<int> snoozeMinutes,
      Value<bool> notificationsSilenced,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DosingSchedulesTableUpdateCompanionBuilder =
    DosingSchedulesCompanion Function({
      Value<String> id,
      Value<String> medicationId,
      Value<String> scheduleType,
      Value<String> times,
      Value<double> pillsPerDose,
      Value<int?> maxPerDay,
      Value<int?> minIntervalHours,
      Value<String?> condition,
      Value<int?> cycleDays,
      Value<DateTime?> cycleStartDate,
      Value<String?> taperingSteps,
      Value<String?> rrule,
      Value<bool> isActive,
      Value<String> importance,
      Value<String> notificationLevel,
      Value<int> snoozeMinutes,
      Value<bool> notificationsSilenced,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$DosingSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $DosingSchedulesTable> {
  $$DosingSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get times => $composableBuilder(
    column: $table.times,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pillsPerDose => $composableBuilder(
    column: $table.pillsPerDose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxPerDay => $composableBuilder(
    column: $table.maxPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minIntervalHours => $composableBuilder(
    column: $table.minIntervalHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cycleStartDate => $composableBuilder(
    column: $table.cycleStartDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taperingSteps => $composableBuilder(
    column: $table.taperingSteps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rrule => $composableBuilder(
    column: $table.rrule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notificationLevel => $composableBuilder(
    column: $table.notificationLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsSilenced => $composableBuilder(
    column: $table.notificationsSilenced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DosingSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $DosingSchedulesTable> {
  $$DosingSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get times => $composableBuilder(
    column: $table.times,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pillsPerDose => $composableBuilder(
    column: $table.pillsPerDose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxPerDay => $composableBuilder(
    column: $table.maxPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minIntervalHours => $composableBuilder(
    column: $table.minIntervalHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cycleStartDate => $composableBuilder(
    column: $table.cycleStartDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taperingSteps => $composableBuilder(
    column: $table.taperingSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rrule => $composableBuilder(
    column: $table.rrule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notificationLevel => $composableBuilder(
    column: $table.notificationLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsSilenced => $composableBuilder(
    column: $table.notificationsSilenced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DosingSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DosingSchedulesTable> {
  $$DosingSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get times =>
      $composableBuilder(column: $table.times, builder: (column) => column);

  GeneratedColumn<double> get pillsPerDose => $composableBuilder(
    column: $table.pillsPerDose,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxPerDay =>
      $composableBuilder(column: $table.maxPerDay, builder: (column) => column);

  GeneratedColumn<int> get minIntervalHours => $composableBuilder(
    column: $table.minIntervalHours,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get cycleDays =>
      $composableBuilder(column: $table.cycleDays, builder: (column) => column);

  GeneratedColumn<DateTime> get cycleStartDate => $composableBuilder(
    column: $table.cycleStartDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taperingSteps => $composableBuilder(
    column: $table.taperingSteps,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rrule =>
      $composableBuilder(column: $table.rrule, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notificationLevel => $composableBuilder(
    column: $table.notificationLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsSilenced => $composableBuilder(
    column: $table.notificationsSilenced,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DosingSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DosingSchedulesTable,
          DbDosingSchedule,
          $$DosingSchedulesTableFilterComposer,
          $$DosingSchedulesTableOrderingComposer,
          $$DosingSchedulesTableAnnotationComposer,
          $$DosingSchedulesTableCreateCompanionBuilder,
          $$DosingSchedulesTableUpdateCompanionBuilder,
          (
            DbDosingSchedule,
            BaseReferences<
              _$AppDatabase,
              $DosingSchedulesTable,
              DbDosingSchedule
            >,
          ),
          DbDosingSchedule,
          PrefetchHooks Function()
        > {
  $$DosingSchedulesTableTableManager(
    _$AppDatabase db,
    $DosingSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DosingSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DosingSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DosingSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<String> times = const Value.absent(),
                Value<double> pillsPerDose = const Value.absent(),
                Value<int?> maxPerDay = const Value.absent(),
                Value<int?> minIntervalHours = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<int?> cycleDays = const Value.absent(),
                Value<DateTime?> cycleStartDate = const Value.absent(),
                Value<String?> taperingSteps = const Value.absent(),
                Value<String?> rrule = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> importance = const Value.absent(),
                Value<String> notificationLevel = const Value.absent(),
                Value<int> snoozeMinutes = const Value.absent(),
                Value<bool> notificationsSilenced = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DosingSchedulesCompanion(
                id: id,
                medicationId: medicationId,
                scheduleType: scheduleType,
                times: times,
                pillsPerDose: pillsPerDose,
                maxPerDay: maxPerDay,
                minIntervalHours: minIntervalHours,
                condition: condition,
                cycleDays: cycleDays,
                cycleStartDate: cycleStartDate,
                taperingSteps: taperingSteps,
                rrule: rrule,
                isActive: isActive,
                importance: importance,
                notificationLevel: notificationLevel,
                snoozeMinutes: snoozeMinutes,
                notificationsSilenced: notificationsSilenced,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String medicationId,
                Value<String> scheduleType = const Value.absent(),
                Value<String> times = const Value.absent(),
                Value<double> pillsPerDose = const Value.absent(),
                Value<int?> maxPerDay = const Value.absent(),
                Value<int?> minIntervalHours = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<int?> cycleDays = const Value.absent(),
                Value<DateTime?> cycleStartDate = const Value.absent(),
                Value<String?> taperingSteps = const Value.absent(),
                Value<String?> rrule = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> importance = const Value.absent(),
                Value<String> notificationLevel = const Value.absent(),
                Value<int> snoozeMinutes = const Value.absent(),
                Value<bool> notificationsSilenced = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DosingSchedulesCompanion.insert(
                id: id,
                medicationId: medicationId,
                scheduleType: scheduleType,
                times: times,
                pillsPerDose: pillsPerDose,
                maxPerDay: maxPerDay,
                minIntervalHours: minIntervalHours,
                condition: condition,
                cycleDays: cycleDays,
                cycleStartDate: cycleStartDate,
                taperingSteps: taperingSteps,
                rrule: rrule,
                isActive: isActive,
                importance: importance,
                notificationLevel: notificationLevel,
                snoozeMinutes: snoozeMinutes,
                notificationsSilenced: notificationsSilenced,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DosingSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DosingSchedulesTable,
      DbDosingSchedule,
      $$DosingSchedulesTableFilterComposer,
      $$DosingSchedulesTableOrderingComposer,
      $$DosingSchedulesTableAnnotationComposer,
      $$DosingSchedulesTableCreateCompanionBuilder,
      $$DosingSchedulesTableUpdateCompanionBuilder,
      (
        DbDosingSchedule,
        BaseReferences<_$AppDatabase, $DosingSchedulesTable, DbDosingSchedule>,
      ),
      DbDosingSchedule,
      PrefetchHooks Function()
    >;
typedef $$SuppliesTableCreateCompanionBuilder =
    SuppliesCompanion Function({
      required String id,
      required String medicationId,
      required double pillsAtPurchase,
      required double currentPills,
      required DateTime purchaseDate,
      Value<int> refillThresholdDays,
      Value<int?> packageUnits,
      Value<String?> packageLabel,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SuppliesTableUpdateCompanionBuilder =
    SuppliesCompanion Function({
      Value<String> id,
      Value<String> medicationId,
      Value<double> pillsAtPurchase,
      Value<double> currentPills,
      Value<DateTime> purchaseDate,
      Value<int> refillThresholdDays,
      Value<int?> packageUnits,
      Value<String?> packageLabel,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SuppliesTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliesTable> {
  $$SuppliesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pillsAtPurchase => $composableBuilder(
    column: $table.pillsAtPurchase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentPills => $composableBuilder(
    column: $table.currentPills,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refillThresholdDays => $composableBuilder(
    column: $table.refillThresholdDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get packageUnits => $composableBuilder(
    column: $table.packageUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageLabel => $composableBuilder(
    column: $table.packageLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SuppliesTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliesTable> {
  $$SuppliesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pillsAtPurchase => $composableBuilder(
    column: $table.pillsAtPurchase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentPills => $composableBuilder(
    column: $table.currentPills,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refillThresholdDays => $composableBuilder(
    column: $table.refillThresholdDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get packageUnits => $composableBuilder(
    column: $table.packageUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageLabel => $composableBuilder(
    column: $table.packageLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SuppliesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliesTable> {
  $$SuppliesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pillsAtPurchase => $composableBuilder(
    column: $table.pillsAtPurchase,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentPills => $composableBuilder(
    column: $table.currentPills,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refillThresholdDays => $composableBuilder(
    column: $table.refillThresholdDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get packageUnits => $composableBuilder(
    column: $table.packageUnits,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packageLabel => $composableBuilder(
    column: $table.packageLabel,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SuppliesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliesTable,
          DbSupply,
          $$SuppliesTableFilterComposer,
          $$SuppliesTableOrderingComposer,
          $$SuppliesTableAnnotationComposer,
          $$SuppliesTableCreateCompanionBuilder,
          $$SuppliesTableUpdateCompanionBuilder,
          (DbSupply, BaseReferences<_$AppDatabase, $SuppliesTable, DbSupply>),
          DbSupply,
          PrefetchHooks Function()
        > {
  $$SuppliesTableTableManager(_$AppDatabase db, $SuppliesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<double> pillsAtPurchase = const Value.absent(),
                Value<double> currentPills = const Value.absent(),
                Value<DateTime> purchaseDate = const Value.absent(),
                Value<int> refillThresholdDays = const Value.absent(),
                Value<int?> packageUnits = const Value.absent(),
                Value<String?> packageLabel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliesCompanion(
                id: id,
                medicationId: medicationId,
                pillsAtPurchase: pillsAtPurchase,
                currentPills: currentPills,
                purchaseDate: purchaseDate,
                refillThresholdDays: refillThresholdDays,
                packageUnits: packageUnits,
                packageLabel: packageLabel,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String medicationId,
                required double pillsAtPurchase,
                required double currentPills,
                required DateTime purchaseDate,
                Value<int> refillThresholdDays = const Value.absent(),
                Value<int?> packageUnits = const Value.absent(),
                Value<String?> packageLabel = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SuppliesCompanion.insert(
                id: id,
                medicationId: medicationId,
                pillsAtPurchase: pillsAtPurchase,
                currentPills: currentPills,
                purchaseDate: purchaseDate,
                refillThresholdDays: refillThresholdDays,
                packageUnits: packageUnits,
                packageLabel: packageLabel,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SuppliesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliesTable,
      DbSupply,
      $$SuppliesTableFilterComposer,
      $$SuppliesTableOrderingComposer,
      $$SuppliesTableAnnotationComposer,
      $$SuppliesTableCreateCompanionBuilder,
      $$SuppliesTableUpdateCompanionBuilder,
      (DbSupply, BaseReferences<_$AppDatabase, $SuppliesTable, DbSupply>),
      DbSupply,
      PrefetchHooks Function()
    >;
typedef $$PrescriptionsTableCreateCompanionBuilder =
    PrescriptionsCompanion Function({
      required String id,
      required String medicationId,
      Value<String?> doctorId,
      Value<String> prescriptionType,
      required DateTime issuedDate,
      required DateTime expiryDate,
      Value<int> totalPackages,
      Value<int> remainingPackages,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PrescriptionsTableUpdateCompanionBuilder =
    PrescriptionsCompanion Function({
      Value<String> id,
      Value<String> medicationId,
      Value<String?> doctorId,
      Value<String> prescriptionType,
      Value<DateTime> issuedDate,
      Value<DateTime> expiryDate,
      Value<int> totalPackages,
      Value<int> remainingPackages,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$PrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionType => $composableBuilder(
    column: $table.prescriptionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPackages => $composableBuilder(
    column: $table.totalPackages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingPackages => $composableBuilder(
    column: $table.remainingPackages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionType => $composableBuilder(
    column: $table.prescriptionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPackages => $composableBuilder(
    column: $table.totalPackages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingPackages => $composableBuilder(
    column: $table.remainingPackages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doctorId =>
      $composableBuilder(column: $table.doctorId, builder: (column) => column);

  GeneratedColumn<String> get prescriptionType => $composableBuilder(
    column: $table.prescriptionType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPackages => $composableBuilder(
    column: $table.totalPackages,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remainingPackages => $composableBuilder(
    column: $table.remainingPackages,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PrescriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrescriptionsTable,
          DbPrescription,
          $$PrescriptionsTableFilterComposer,
          $$PrescriptionsTableOrderingComposer,
          $$PrescriptionsTableAnnotationComposer,
          $$PrescriptionsTableCreateCompanionBuilder,
          $$PrescriptionsTableUpdateCompanionBuilder,
          (
            DbPrescription,
            BaseReferences<_$AppDatabase, $PrescriptionsTable, DbPrescription>,
          ),
          DbPrescription,
          PrefetchHooks Function()
        > {
  $$PrescriptionsTableTableManager(_$AppDatabase db, $PrescriptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String?> doctorId = const Value.absent(),
                Value<String> prescriptionType = const Value.absent(),
                Value<DateTime> issuedDate = const Value.absent(),
                Value<DateTime> expiryDate = const Value.absent(),
                Value<int> totalPackages = const Value.absent(),
                Value<int> remainingPackages = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion(
                id: id,
                medicationId: medicationId,
                doctorId: doctorId,
                prescriptionType: prescriptionType,
                issuedDate: issuedDate,
                expiryDate: expiryDate,
                totalPackages: totalPackages,
                remainingPackages: remainingPackages,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String medicationId,
                Value<String?> doctorId = const Value.absent(),
                Value<String> prescriptionType = const Value.absent(),
                required DateTime issuedDate,
                required DateTime expiryDate,
                Value<int> totalPackages = const Value.absent(),
                Value<int> remainingPackages = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion.insert(
                id: id,
                medicationId: medicationId,
                doctorId: doctorId,
                prescriptionType: prescriptionType,
                issuedDate: issuedDate,
                expiryDate: expiryDate,
                totalPackages: totalPackages,
                remainingPackages: remainingPackages,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrescriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrescriptionsTable,
      DbPrescription,
      $$PrescriptionsTableFilterComposer,
      $$PrescriptionsTableOrderingComposer,
      $$PrescriptionsTableAnnotationComposer,
      $$PrescriptionsTableCreateCompanionBuilder,
      $$PrescriptionsTableUpdateCompanionBuilder,
      (
        DbPrescription,
        BaseReferences<_$AppDatabase, $PrescriptionsTable, DbPrescription>,
      ),
      DbPrescription,
      PrefetchHooks Function()
    >;
typedef $$DoctorsTableCreateCompanionBuilder =
    DoctorsCompanion Function({
      required String id,
      required String userId,
      required String name,
      Value<String?> surname,
      Value<String?> specialization,
      Value<String?> email,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> scheduleJson,
      Value<String?> secretaryName,
      Value<String?> secretaryEmail,
      Value<String?> secretaryPhone,
      Value<String?> secretaryScheduleJson,
      Value<String?> prescriptionMessageTemplate,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DoctorsTableUpdateCompanionBuilder =
    DoctorsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String?> surname,
      Value<String?> specialization,
      Value<String?> email,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> scheduleJson,
      Value<String?> secretaryName,
      Value<String?> secretaryEmail,
      Value<String?> secretaryPhone,
      Value<String?> secretaryScheduleJson,
      Value<String?> prescriptionMessageTemplate,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$DoctorsTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get surname => $composableBuilder(
    column: $table.surname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleJson => $composableBuilder(
    column: $table.scheduleJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secretaryName => $composableBuilder(
    column: $table.secretaryName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secretaryEmail => $composableBuilder(
    column: $table.secretaryEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secretaryPhone => $composableBuilder(
    column: $table.secretaryPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secretaryScheduleJson => $composableBuilder(
    column: $table.secretaryScheduleJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionMessageTemplate => $composableBuilder(
    column: $table.prescriptionMessageTemplate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoctorsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get surname => $composableBuilder(
    column: $table.surname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleJson => $composableBuilder(
    column: $table.scheduleJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secretaryName => $composableBuilder(
    column: $table.secretaryName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secretaryEmail => $composableBuilder(
    column: $table.secretaryEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secretaryPhone => $composableBuilder(
    column: $table.secretaryPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secretaryScheduleJson => $composableBuilder(
    column: $table.secretaryScheduleJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionMessageTemplate => $composableBuilder(
    column: $table.prescriptionMessageTemplate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoctorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get surname =>
      $composableBuilder(column: $table.surname, builder: (column) => column);

  GeneratedColumn<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get scheduleJson => $composableBuilder(
    column: $table.scheduleJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secretaryName => $composableBuilder(
    column: $table.secretaryName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secretaryEmail => $composableBuilder(
    column: $table.secretaryEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secretaryPhone => $composableBuilder(
    column: $table.secretaryPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secretaryScheduleJson => $composableBuilder(
    column: $table.secretaryScheduleJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prescriptionMessageTemplate => $composableBuilder(
    column: $table.prescriptionMessageTemplate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DoctorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoctorsTable,
          DbDoctor,
          $$DoctorsTableFilterComposer,
          $$DoctorsTableOrderingComposer,
          $$DoctorsTableAnnotationComposer,
          $$DoctorsTableCreateCompanionBuilder,
          $$DoctorsTableUpdateCompanionBuilder,
          (DbDoctor, BaseReferences<_$AppDatabase, $DoctorsTable, DbDoctor>),
          DbDoctor,
          PrefetchHooks Function()
        > {
  $$DoctorsTableTableManager(_$AppDatabase db, $DoctorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> surname = const Value.absent(),
                Value<String?> specialization = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> scheduleJson = const Value.absent(),
                Value<String?> secretaryName = const Value.absent(),
                Value<String?> secretaryEmail = const Value.absent(),
                Value<String?> secretaryPhone = const Value.absent(),
                Value<String?> secretaryScheduleJson = const Value.absent(),
                Value<String?> prescriptionMessageTemplate =
                    const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoctorsCompanion(
                id: id,
                userId: userId,
                name: name,
                surname: surname,
                specialization: specialization,
                email: email,
                phone: phone,
                address: address,
                scheduleJson: scheduleJson,
                secretaryName: secretaryName,
                secretaryEmail: secretaryEmail,
                secretaryPhone: secretaryPhone,
                secretaryScheduleJson: secretaryScheduleJson,
                prescriptionMessageTemplate: prescriptionMessageTemplate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                Value<String?> surname = const Value.absent(),
                Value<String?> specialization = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> scheduleJson = const Value.absent(),
                Value<String?> secretaryName = const Value.absent(),
                Value<String?> secretaryEmail = const Value.absent(),
                Value<String?> secretaryPhone = const Value.absent(),
                Value<String?> secretaryScheduleJson = const Value.absent(),
                Value<String?> prescriptionMessageTemplate =
                    const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DoctorsCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                surname: surname,
                specialization: specialization,
                email: email,
                phone: phone,
                address: address,
                scheduleJson: scheduleJson,
                secretaryName: secretaryName,
                secretaryEmail: secretaryEmail,
                secretaryPhone: secretaryPhone,
                secretaryScheduleJson: secretaryScheduleJson,
                prescriptionMessageTemplate: prescriptionMessageTemplate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoctorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoctorsTable,
      DbDoctor,
      $$DoctorsTableFilterComposer,
      $$DoctorsTableOrderingComposer,
      $$DoctorsTableAnnotationComposer,
      $$DoctorsTableCreateCompanionBuilder,
      $$DoctorsTableUpdateCompanionBuilder,
      (DbDoctor, BaseReferences<_$AppDatabase, $DoctorsTable, DbDoctor>),
      DbDoctor,
      PrefetchHooks Function()
    >;
typedef $$DoseEventsTableCreateCompanionBuilder =
    DoseEventsCompanion Function({
      required String id,
      required String medicationId,
      Value<String?> dosingScheduleId,
      required String profileId,
      required DateTime dueAt,
      Value<DateTime?> takenAt,
      Value<String> status,
      Value<int> snoozeCount,
      Value<String?> actorUserId,
      Value<String?> actorDeviceId,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DoseEventsTableUpdateCompanionBuilder =
    DoseEventsCompanion Function({
      Value<String> id,
      Value<String> medicationId,
      Value<String?> dosingScheduleId,
      Value<String> profileId,
      Value<DateTime> dueAt,
      Value<DateTime?> takenAt,
      Value<String> status,
      Value<int> snoozeCount,
      Value<String?> actorUserId,
      Value<String?> actorDeviceId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$DoseEventsTableFilterComposer
    extends Composer<_$AppDatabase, $DoseEventsTable> {
  $$DoseEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosingScheduleId => $composableBuilder(
    column: $table.dosingScheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorDeviceId => $composableBuilder(
    column: $table.actorDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoseEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseEventsTable> {
  $$DoseEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosingScheduleId => $composableBuilder(
    column: $table.dosingScheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorDeviceId => $composableBuilder(
    column: $table.actorDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoseEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseEventsTable> {
  $$DoseEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dosingScheduleId => $composableBuilder(
    column: $table.dosingScheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorDeviceId => $composableBuilder(
    column: $table.actorDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DoseEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoseEventsTable,
          DbDoseEvent,
          $$DoseEventsTableFilterComposer,
          $$DoseEventsTableOrderingComposer,
          $$DoseEventsTableAnnotationComposer,
          $$DoseEventsTableCreateCompanionBuilder,
          $$DoseEventsTableUpdateCompanionBuilder,
          (
            DbDoseEvent,
            BaseReferences<_$AppDatabase, $DoseEventsTable, DbDoseEvent>,
          ),
          DbDoseEvent,
          PrefetchHooks Function()
        > {
  $$DoseEventsTableTableManager(_$AppDatabase db, $DoseEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String?> dosingScheduleId = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime?> takenAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> snoozeCount = const Value.absent(),
                Value<String?> actorUserId = const Value.absent(),
                Value<String?> actorDeviceId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoseEventsCompanion(
                id: id,
                medicationId: medicationId,
                dosingScheduleId: dosingScheduleId,
                profileId: profileId,
                dueAt: dueAt,
                takenAt: takenAt,
                status: status,
                snoozeCount: snoozeCount,
                actorUserId: actorUserId,
                actorDeviceId: actorDeviceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String medicationId,
                Value<String?> dosingScheduleId = const Value.absent(),
                required String profileId,
                required DateTime dueAt,
                Value<DateTime?> takenAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> snoozeCount = const Value.absent(),
                Value<String?> actorUserId = const Value.absent(),
                Value<String?> actorDeviceId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DoseEventsCompanion.insert(
                id: id,
                medicationId: medicationId,
                dosingScheduleId: dosingScheduleId,
                profileId: profileId,
                dueAt: dueAt,
                takenAt: takenAt,
                status: status,
                snoozeCount: snoozeCount,
                actorUserId: actorUserId,
                actorDeviceId: actorDeviceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoseEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoseEventsTable,
      DbDoseEvent,
      $$DoseEventsTableFilterComposer,
      $$DoseEventsTableOrderingComposer,
      $$DoseEventsTableAnnotationComposer,
      $$DoseEventsTableCreateCompanionBuilder,
      $$DoseEventsTableUpdateCompanionBuilder,
      (
        DbDoseEvent,
        BaseReferences<_$AppDatabase, $DoseEventsTable, DbDoseEvent>,
      ),
      DbDoseEvent,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableTableCreateCompanionBuilder =
    UserSettingsTableCompanion Function({
      required String userId,
      Value<String> catalogCountry,
      Value<int> defaultRefillThreshold,
      Value<String> defaultTrackingMode,
      Value<int> defaultSnoozeMinutes,
      Value<int> graceMinutes,
      Value<bool> notifyCaregivers,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableTableUpdateCompanionBuilder =
    UserSettingsTableCompanion Function({
      Value<String> userId,
      Value<String> catalogCountry,
      Value<int> defaultRefillThreshold,
      Value<String> defaultTrackingMode,
      Value<int> defaultSnoozeMinutes,
      Value<int> graceMinutes,
      Value<bool> notifyCaregivers,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRefillThreshold => $composableBuilder(
    column: $table.defaultRefillThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultTrackingMode => $composableBuilder(
    column: $table.defaultTrackingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get graceMinutes => $composableBuilder(
    column: $table.graceMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyCaregivers => $composableBuilder(
    column: $table.notifyCaregivers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRefillThreshold => $composableBuilder(
    column: $table.defaultRefillThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultTrackingMode => $composableBuilder(
    column: $table.defaultTrackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get graceMinutes => $composableBuilder(
    column: $table.graceMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyCaregivers => $composableBuilder(
    column: $table.notifyCaregivers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get catalogCountry => $composableBuilder(
    column: $table.catalogCountry,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRefillThreshold => $composableBuilder(
    column: $table.defaultRefillThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultTrackingMode => $composableBuilder(
    column: $table.defaultTrackingMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get graceMinutes => $composableBuilder(
    column: $table.graceMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyCaregivers => $composableBuilder(
    column: $table.notifyCaregivers,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTableTable,
          DbUserSettings,
          $$UserSettingsTableTableFilterComposer,
          $$UserSettingsTableTableOrderingComposer,
          $$UserSettingsTableTableAnnotationComposer,
          $$UserSettingsTableTableCreateCompanionBuilder,
          $$UserSettingsTableTableUpdateCompanionBuilder,
          (
            DbUserSettings,
            BaseReferences<
              _$AppDatabase,
              $UserSettingsTableTable,
              DbUserSettings
            >,
          ),
          DbUserSettings,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableTableManager(
    _$AppDatabase db,
    $UserSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> catalogCountry = const Value.absent(),
                Value<int> defaultRefillThreshold = const Value.absent(),
                Value<String> defaultTrackingMode = const Value.absent(),
                Value<int> defaultSnoozeMinutes = const Value.absent(),
                Value<int> graceMinutes = const Value.absent(),
                Value<bool> notifyCaregivers = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion(
                userId: userId,
                catalogCountry: catalogCountry,
                defaultRefillThreshold: defaultRefillThreshold,
                defaultTrackingMode: defaultTrackingMode,
                defaultSnoozeMinutes: defaultSnoozeMinutes,
                graceMinutes: graceMinutes,
                notifyCaregivers: notifyCaregivers,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                Value<String> catalogCountry = const Value.absent(),
                Value<int> defaultRefillThreshold = const Value.absent(),
                Value<String> defaultTrackingMode = const Value.absent(),
                Value<int> defaultSnoozeMinutes = const Value.absent(),
                Value<int> graceMinutes = const Value.absent(),
                Value<bool> notifyCaregivers = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion.insert(
                userId: userId,
                catalogCountry: catalogCountry,
                defaultRefillThreshold: defaultRefillThreshold,
                defaultTrackingMode: defaultTrackingMode,
                defaultSnoozeMinutes: defaultSnoozeMinutes,
                graceMinutes: graceMinutes,
                notifyCaregivers: notifyCaregivers,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTableTable,
      DbUserSettings,
      $$UserSettingsTableTableFilterComposer,
      $$UserSettingsTableTableOrderingComposer,
      $$UserSettingsTableTableAnnotationComposer,
      $$UserSettingsTableTableCreateCompanionBuilder,
      $$UserSettingsTableTableUpdateCompanionBuilder,
      (
        DbUserSettings,
        BaseReferences<_$AppDatabase, $UserSettingsTableTable, DbUserSettings>,
      ),
      DbUserSettings,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$DosingSchedulesTableTableManager get dosingSchedules =>
      $$DosingSchedulesTableTableManager(_db, _db.dosingSchedules);
  $$SuppliesTableTableManager get supplies =>
      $$SuppliesTableTableManager(_db, _db.supplies);
  $$PrescriptionsTableTableManager get prescriptions =>
      $$PrescriptionsTableTableManager(_db, _db.prescriptions);
  $$DoctorsTableTableManager get doctors =>
      $$DoctorsTableTableManager(_db, _db.doctors);
  $$DoseEventsTableTableManager get doseEvents =>
      $$DoseEventsTableTableManager(_db, _db.doseEvents);
  $$UserSettingsTableTableTableManager get userSettingsTable =>
      $$UserSettingsTableTableTableManager(_db, _db.userSettingsTable);
}
