import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'dose_event_dao.g.dart';

@DriftAccessor(tables: [DoseEvents])
class DoseEventDao extends DatabaseAccessor<AppDatabase>
    with _$DoseEventDaoMixin {
  DoseEventDao(super.db);

  /// Watch all dose events reactively.
  Stream<List<DbDoseEvent>> watchAll() => select(doseEvents).watch();

  /// Get all dose events.
  Future<List<DbDoseEvent>> getAll() => select(doseEvents).get();

  /// Get a single dose event by [id].
  Future<DbDoseEvent> getById(String id) =>
      (select(doseEvents)..where((t) => t.id.equals(id))).getSingle();

  /// Insert a single dose event.
  Future<void> insertOne(DoseEventsCompanion entry) =>
      into(doseEvents).insert(entry, mode: InsertMode.insertOrReplace);

  /// Bulk-insert dose events (for bootstrap).
  Future<void> insertBatch(List<DoseEventsCompanion> entries) async {
    await batch((b) {
      b.insertAll(doseEvents, entries, mode: InsertMode.insertOrReplace);
    });
  }

  /// Update a single dose event by [id].
  Future<void> updateOne(String id, DoseEventsCompanion entry) =>
      (update(doseEvents)..where((t) => t.id.equals(id))).write(entry);

  /// Delete a single dose event by [id].
  Future<void> deleteById(String id) =>
      (delete(doseEvents)..where((t) => t.id.equals(id))).go();

  /// Delete all dose events.
  Future<void> deleteAll() => delete(doseEvents).go();

  // ---------------------------------------------------------------------------
  // Filtered queries
  // ---------------------------------------------------------------------------

  /// Get all events whose [dueAt] falls on the given [date].
  Future<List<DbDoseEvent>> getEventsForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(doseEvents)
          ..where((t) =>
              t.dueAt.isBiggerOrEqualValue(start) &
              t.dueAt.isSmallerThanValue(end)))
        .get();
  }

  /// Watch all events whose [dueAt] falls on the given [date].
  Stream<List<DbDoseEvent>> watchEventsForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(doseEvents)
          ..where((t) =>
              t.dueAt.isBiggerOrEqualValue(start) &
              t.dueAt.isSmallerThanValue(end))
          ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]))
        .watch();
  }

  /// Get all events for a specific medication.
  Future<List<DbDoseEvent>> getEventsForMedication(String medicationId) =>
      (select(doseEvents)
            ..where((t) => t.medicationId.equals(medicationId))
            ..orderBy([(t) => OrderingTerm.desc(t.dueAt)]))
          .get();

  /// Watch all events for a specific medication.
  Stream<List<DbDoseEvent>> watchEventsForMedication(String medicationId) =>
      (select(doseEvents)
            ..where((t) => t.medicationId.equals(medicationId))
            ..orderBy([(t) => OrderingTerm.desc(t.dueAt)]))
          .watch();

  /// Get all events for a specific profile.
  Future<List<DbDoseEvent>> getEventsForProfile(String profileId) =>
      (select(doseEvents)
            ..where((t) => t.profileId.equals(profileId))
            ..orderBy([(t) => OrderingTerm.desc(t.dueAt)]))
          .get();

  /// Get pending events past their due date (candidates for auto-miss).
  Future<List<DbDoseEvent>> getPendingOverdue(DateTime now) =>
      (select(doseEvents)
            ..where((t) =>
                t.status.equals('pending') &
                t.dueAt.isSmallerThanValue(now)))
          .get();
}
