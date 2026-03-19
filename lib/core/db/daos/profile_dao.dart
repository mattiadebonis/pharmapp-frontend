import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'profile_dao.g.dart';

@DriftAccessor(tables: [Profiles])
class ProfileDao extends DatabaseAccessor<AppDatabase>
    with _$ProfileDaoMixin {
  ProfileDao(super.db);

  /// Watch all profiles reactively.
  Stream<List<DbProfile>> watchAll() => select(profiles).watch();

  /// Get all profiles.
  Future<List<DbProfile>> getAll() => select(profiles).get();

  /// Get a single profile by [id].
  Future<DbProfile> getById(String id) =>
      (select(profiles)..where((t) => t.id.equals(id))).getSingle();

  /// Insert a single profile.
  Future<void> insertOne(ProfilesCompanion entry) =>
      into(profiles).insert(entry, mode: InsertMode.insertOrReplace);

  /// Bulk-insert profiles (for bootstrap).
  Future<void> insertBatch(List<ProfilesCompanion> entries) async {
    await batch((b) {
      b.insertAll(profiles, entries, mode: InsertMode.insertOrReplace);
    });
  }

  /// Update a single profile by [id].
  Future<void> updateOne(String id, ProfilesCompanion entry) =>
      (update(profiles)..where((t) => t.id.equals(id))).write(entry);

  /// Delete a single profile by [id].
  Future<void> deleteById(String id) =>
      (delete(profiles)..where((t) => t.id.equals(id))).go();

  /// Delete all profiles.
  Future<void> deleteAll() => delete(profiles).go();
}
