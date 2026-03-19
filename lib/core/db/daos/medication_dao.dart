import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'medication_dao.g.dart';

/// A joined view of a medication with its related schedules, supply records,
/// and prescriptions.
class MedicationWithDetails {
  final DbMedication medication;
  final List<DbDosingSchedule> schedules;
  final List<DbSupply> supplies;
  final List<DbPrescription> prescriptions;

  const MedicationWithDetails({
    required this.medication,
    required this.schedules,
    required this.supplies,
    required this.prescriptions,
  });
}

@DriftAccessor(tables: [Medications, DosingSchedules, Supplies, Prescriptions])
class MedicationDao extends DatabaseAccessor<AppDatabase>
    with _$MedicationDaoMixin {
  MedicationDao(super.db);

  // ---------------------------------------------------------------------------
  // Medications
  // ---------------------------------------------------------------------------

  /// Watch all medications reactively.
  Stream<List<DbMedication>> watchAll() => select(medications).watch();

  /// Get all medications.
  Future<List<DbMedication>> getAll() => select(medications).get();

  /// Get a single medication by [id].
  Future<DbMedication> getById(String id) =>
      (select(medications)..where((t) => t.id.equals(id))).getSingle();

  /// Insert a single medication.
  Future<void> insertOne(MedicationsCompanion entry) =>
      into(medications).insert(entry, mode: InsertMode.insertOrReplace);

  /// Bulk-insert medications (for bootstrap).
  Future<void> insertBatch(List<MedicationsCompanion> entries) async {
    await batch((b) {
      b.insertAll(medications, entries, mode: InsertMode.insertOrReplace);
    });
  }

  /// Update a single medication by [id].
  Future<void> updateOne(String id, MedicationsCompanion entry) =>
      (update(medications)..where((t) => t.id.equals(id))).write(entry);

  /// Delete a single medication by [id].
  Future<void> deleteById(String id) =>
      (delete(medications)..where((t) => t.id.equals(id))).go();

  /// Delete all medications.
  Future<void> deleteAll() => delete(medications).go();

  // ---------------------------------------------------------------------------
  // Medication with details (joins)
  // ---------------------------------------------------------------------------

  /// Fetch a single medication together with its schedules, supply records,
  /// and prescriptions.
  Future<MedicationWithDetails> getMedicationWithDetails(String id) async {
    final med = await getById(id);
    final scheds = await getSchedulesForMedication(id);
    final sups = await getSupplyForMedication(id);
    final presc = await getPrescriptionsForMedication(id);
    return MedicationWithDetails(
      medication: med,
      schedules: scheds,
      supplies: sups,
      prescriptions: presc,
    );
  }

  // ---------------------------------------------------------------------------
  // DosingSchedules
  // ---------------------------------------------------------------------------

  Future<List<DbDosingSchedule>> getSchedulesForMedication(
      String medicationId) =>
      (select(dosingSchedules)
            ..where((t) => t.medicationId.equals(medicationId)))
          .get();

  Stream<List<DbDosingSchedule>> watchSchedulesForMedication(
      String medicationId) =>
      (select(dosingSchedules)
            ..where((t) => t.medicationId.equals(medicationId)))
          .watch();

  Future<void> insertSchedule(DosingSchedulesCompanion entry) =>
      into(dosingSchedules).insert(entry, mode: InsertMode.insertOrReplace);

  Future<void> insertScheduleBatch(
      List<DosingSchedulesCompanion> entries) async {
    await batch((b) {
      b.insertAll(dosingSchedules, entries, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> updateSchedule(String id, DosingSchedulesCompanion entry) =>
      (update(dosingSchedules)..where((t) => t.id.equals(id))).write(entry);

  Future<void> deleteScheduleById(String id) =>
      (delete(dosingSchedules)..where((t) => t.id.equals(id))).go();

  Future<void> deleteSchedulesForMedication(String medicationId) =>
      (delete(dosingSchedules)
            ..where((t) => t.medicationId.equals(medicationId)))
          .go();

  // ---------------------------------------------------------------------------
  // Supplies
  // ---------------------------------------------------------------------------

  Future<List<DbSupply>> getSupplyForMedication(String medicationId) =>
      (select(supplies)..where((t) => t.medicationId.equals(medicationId)))
          .get();

  Stream<List<DbSupply>> watchSupplyForMedication(String medicationId) =>
      (select(supplies)..where((t) => t.medicationId.equals(medicationId)))
          .watch();

  Future<void> insertSupply(SuppliesCompanion entry) =>
      into(supplies).insert(entry, mode: InsertMode.insertOrReplace);

  Future<void> insertSupplyBatch(List<SuppliesCompanion> entries) async {
    await batch((b) {
      b.insertAll(supplies, entries, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> updateSupply(String id, SuppliesCompanion entry) =>
      (update(supplies)..where((t) => t.id.equals(id))).write(entry);

  Future<void> deleteSupplyById(String id) =>
      (delete(supplies)..where((t) => t.id.equals(id))).go();

  Future<void> deleteSupplyForMedication(String medicationId) =>
      (delete(supplies)..where((t) => t.medicationId.equals(medicationId)))
          .go();

  // ---------------------------------------------------------------------------
  // Prescriptions
  // ---------------------------------------------------------------------------

  Future<List<DbPrescription>> getPrescriptionsForMedication(
      String medicationId) =>
      (select(prescriptions)
            ..where((t) => t.medicationId.equals(medicationId)))
          .get();

  Stream<List<DbPrescription>> watchPrescriptionsForMedication(
      String medicationId) =>
      (select(prescriptions)
            ..where((t) => t.medicationId.equals(medicationId)))
          .watch();

  Future<void> insertPrescription(PrescriptionsCompanion entry) =>
      into(prescriptions).insert(entry, mode: InsertMode.insertOrReplace);

  Future<void> insertPrescriptionBatch(
      List<PrescriptionsCompanion> entries) async {
    await batch((b) {
      b.insertAll(prescriptions, entries, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> updatePrescription(
          String id, PrescriptionsCompanion entry) =>
      (update(prescriptions)..where((t) => t.id.equals(id))).write(entry);

  Future<void> deletePrescriptionById(String id) =>
      (delete(prescriptions)..where((t) => t.id.equals(id))).go();

  Future<void> deletePrescriptionsForMedication(String medicationId) =>
      (delete(prescriptions)
            ..where((t) => t.medicationId.equals(medicationId)))
          .go();
}
