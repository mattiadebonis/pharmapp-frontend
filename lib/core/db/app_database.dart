import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';
import 'daos/profile_dao.dart';
import 'daos/medication_dao.dart';
import 'daos/doctor_dao.dart';
import 'daos/dose_event_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Profiles,
    Medications,
    DosingSchedules,
    Supplies,
    Prescriptions,
    Doctors,
    DoseEvents,
    UserSettingsTable,
  ],
  daos: [
    ProfileDao,
    MedicationDao,
    DoctorDao,
    DoseEventDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Test-friendly constructor that accepts any [QueryExecutor].
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  /// Clear all tables (for bootstrap refresh).
  Future<void> clearAll() async {
    await transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'pharma_reminder.db'));
    return NativeDatabase.createInBackground(file);
  });
}
