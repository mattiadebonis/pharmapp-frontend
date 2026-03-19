import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'doctor_dao.g.dart';

@DriftAccessor(tables: [Doctors])
class DoctorDao extends DatabaseAccessor<AppDatabase>
    with _$DoctorDaoMixin {
  DoctorDao(super.db);

  /// Watch all doctors reactively.
  Stream<List<DbDoctor>> watchAll() => select(doctors).watch();

  /// Get all doctors.
  Future<List<DbDoctor>> getAll() => select(doctors).get();

  /// Get a single doctor by [id].
  Future<DbDoctor> getById(String id) =>
      (select(doctors)..where((t) => t.id.equals(id))).getSingle();

  /// Insert a single doctor.
  Future<void> insertOne(DoctorsCompanion entry) =>
      into(doctors).insert(entry, mode: InsertMode.insertOrReplace);

  /// Bulk-insert doctors (for bootstrap).
  Future<void> insertBatch(List<DoctorsCompanion> entries) async {
    await batch((b) {
      b.insertAll(doctors, entries, mode: InsertMode.insertOrReplace);
    });
  }

  /// Update a single doctor by [id].
  Future<void> updateOne(String id, DoctorsCompanion entry) =>
      (update(doctors)..where((t) => t.id.equals(id))).write(entry);

  /// Delete a single doctor by [id].
  Future<void> deleteById(String id) =>
      (delete(doctors)..where((t) => t.id.equals(id))).go();

  /// Delete all doctors.
  Future<void> deleteAll() => delete(doctors).go();
}
