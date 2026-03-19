import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Singleton provider for the Drift database.
///
/// All DAOs are accessible via `db.profileDao`, `db.medicationDao`, etc.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
