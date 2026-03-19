import 'package:drift/drift.dart';

// ---------------------------------------------------------------------------
// Profiles
// ---------------------------------------------------------------------------
@DataClassName('DbProfile')
class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().named('user_id')();
  TextColumn get profileType =>
      text().named('profile_type').withDefault(const Constant('own'))();
  TextColumn get displayName => text().named('display_name')();
  DateTimeColumn get birthDate =>
      dateTime().named('birth_date').nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get emoji => text().nullable()();
  TextColumn get parentUserId =>
      text().named('parent_user_id').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Medications
// ---------------------------------------------------------------------------
@DataClassName('DbMedication')
class Medications extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().named('profile_id')();
  TextColumn get catalogProductKey =>
      text().named('catalog_product_key').nullable()();
  TextColumn get catalogCountry =>
      text().named('catalog_country').nullable()();
  TextColumn get name => text()();
  TextColumn get principle => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get category =>
      text().withDefault(const Constant('farmaco'))();
  TextColumn get trackingMode =>
      text().named('tracking_mode').withDefault(const Constant('passive'))();
  BoolColumn get requiresPrescription =>
      boolean().named('requires_prescription').withDefault(const Constant(false))();
  BoolColumn get isPaused =>
      boolean().named('is_paused').withDefault(const Constant(false))();
  BoolColumn get isArchived =>
      boolean().named('is_archived').withDefault(const Constant(false))();
  BoolColumn get sharedWithCaregiver =>
      boolean().named('shared_with_caregiver').withDefault(const Constant(false))();
  TextColumn get imageUrl => text().named('image_url').nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get catalogSnapshot =>
      text().named('catalog_snapshot').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// DosingSchedules
// ---------------------------------------------------------------------------
@DataClassName('DbDosingSchedule')
class DosingSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text().named('medication_id')();
  TextColumn get scheduleType =>
      text().named('schedule_type').withDefault(const Constant('scheduled'))();
  TextColumn get times => text().withDefault(const Constant('[]'))();
  RealColumn get pillsPerDose =>
      real().named('pills_per_dose').withDefault(const Constant(1.0))();
  IntColumn get maxPerDay =>
      integer().named('max_per_day').nullable()();
  IntColumn get minIntervalHours =>
      integer().named('min_interval_hours').nullable()();
  TextColumn get condition => text().nullable()();
  IntColumn get cycleDays =>
      integer().named('cycle_days').nullable()();
  DateTimeColumn get cycleStartDate =>
      dateTime().named('cycle_start_date').nullable()();
  TextColumn get taperingSteps =>
      text().named('tapering_steps').nullable()();
  TextColumn get rrule => text().nullable()();
  BoolColumn get isActive =>
      boolean().named('is_active').withDefault(const Constant(true))();
  TextColumn get importance =>
      text().withDefault(const Constant('standard'))();
  TextColumn get notificationLevel =>
      text().named('notification_level').withDefault(const Constant('normal'))();
  IntColumn get snoozeMinutes =>
      integer().named('snooze_minutes').withDefault(const Constant(10))();
  BoolColumn get notificationsSilenced =>
      boolean().named('notifications_silenced').withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Supplies
// ---------------------------------------------------------------------------
@DataClassName('DbSupply')
class Supplies extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text().named('medication_id')();
  RealColumn get pillsAtPurchase =>
      real().named('pills_at_purchase')();
  RealColumn get currentPills => real().named('current_pills')();
  DateTimeColumn get purchaseDate =>
      dateTime().named('purchase_date')();
  IntColumn get refillThresholdDays =>
      integer().named('refill_threshold_days').withDefault(const Constant(7))();
  IntColumn get packageUnits =>
      integer().named('package_units').nullable()();
  TextColumn get packageLabel =>
      text().named('package_label').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Prescriptions
// ---------------------------------------------------------------------------
@DataClassName('DbPrescription')
class Prescriptions extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text().named('medication_id')();
  TextColumn get doctorId =>
      text().named('doctor_id').nullable()();
  TextColumn get prescriptionType =>
      text().named('prescription_type').withDefault(const Constant('ricetta_rossa'))();
  DateTimeColumn get issuedDate =>
      dateTime().named('issued_date')();
  DateTimeColumn get expiryDate =>
      dateTime().named('expiry_date')();
  IntColumn get totalPackages =>
      integer().named('total_packages').withDefault(const Constant(1))();
  IntColumn get remainingPackages =>
      integer().named('remaining_packages').withDefault(const Constant(1))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Doctors
// ---------------------------------------------------------------------------
@DataClassName('DbDoctor')
class Doctors extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().named('user_id')();
  TextColumn get name => text()();
  TextColumn get surname => text().nullable()();
  TextColumn get specialization => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get scheduleJson =>
      text().named('schedule_json').nullable()();
  TextColumn get secretaryName =>
      text().named('secretary_name').nullable()();
  TextColumn get secretaryEmail =>
      text().named('secretary_email').nullable()();
  TextColumn get secretaryPhone =>
      text().named('secretary_phone').nullable()();
  TextColumn get secretaryScheduleJson =>
      text().named('secretary_schedule_json').nullable()();
  TextColumn get prescriptionMessageTemplate =>
      text().named('prescription_message_template').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// DoseEvents
// ---------------------------------------------------------------------------
@DataClassName('DbDoseEvent')
class DoseEvents extends Table {
  TextColumn get id => text()();
  TextColumn get medicationId => text().named('medication_id')();
  TextColumn get dosingScheduleId =>
      text().named('dosing_schedule_id').nullable()();
  TextColumn get profileId => text().named('profile_id')();
  DateTimeColumn get dueAt => dateTime().named('due_at')();
  DateTimeColumn get takenAt =>
      dateTime().named('taken_at').nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))();
  IntColumn get snoozeCount =>
      integer().named('snooze_count').withDefault(const Constant(0))();
  TextColumn get actorUserId =>
      text().named('actor_user_id').nullable()();
  TextColumn get actorDeviceId =>
      text().named('actor_device_id').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// UserSettings
// ---------------------------------------------------------------------------
@DataClassName('DbUserSettings')
class UserSettingsTable extends Table {
  TextColumn get userId => text().named('user_id')();
  TextColumn get catalogCountry =>
      text().named('catalog_country').withDefault(const Constant('it'))();
  IntColumn get defaultRefillThreshold =>
      integer().named('default_refill_threshold').withDefault(const Constant(7))();
  TextColumn get defaultTrackingMode =>
      text().named('default_tracking_mode').withDefault(const Constant('passive'))();
  IntColumn get defaultSnoozeMinutes =>
      integer().named('default_snooze_minutes').withDefault(const Constant(10))();
  IntColumn get graceMinutes =>
      integer().named('grace_minutes').withDefault(const Constant(120))();
  BoolColumn get notifyCaregivers =>
      boolean().named('notify_caregivers').withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  String get tableName => 'user_settings';

  @override
  Set<Column> get primaryKey => {userId};
}
