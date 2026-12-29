import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:proposits/features/goals/data/tables/goals.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Goals])
class AppDatabase extends _$AppDatabase {
  new([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'proposits',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(goals, goals.year);
        await customStatement(
          "update goals set year = cast(strftime('%Y', created_at, "
          "'unixepoch') as integer) where year = 0",
        );
      }
    },
  );
}
