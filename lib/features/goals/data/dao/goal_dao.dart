import 'package:drift/drift.dart';
import 'package:proposits/features/goals/data/database/app_database.dart';
import 'package:proposits/features/goals/data/tables/goals.dart';

part 'goal_dao.g.dart';

@DriftAccessor(tables: [Goals])
class GoalDao extends DatabaseAccessor<AppDatabase> with _$GoalDaoMixin {
  new(super.attachedDatabase);

  Stream<List<GoalRow>> watchActive(int year) =>
      (select(goals)
            ..where((row) => row.archived.equals(false) & row.year.equals(year))
            ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
          .watch();

  Stream<GoalRow?> watchById(String id) =>
      (select(goals)..where((row) => row.id.equals(id))).watchSingleOrNull();

  Future<GoalRow?> findById(String id) =>
      (select(goals)..where((row) => row.id.equals(id))).getSingleOrNull();

  Future<void> upsert(GoalsCompanion row) =>
      into(goals).insertOnConflictUpdate(row);

  Future<int> archive(String id, DateTime updatedAt) =>
      _setArchived(id, archived: true, updatedAt: updatedAt);

  Future<int> restore(String id, DateTime updatedAt) =>
      _setArchived(id, archived: false, updatedAt: updatedAt);

  Future<int> _setArchived(
    String id, {
    required bool archived,
    required DateTime updatedAt,
  }) => (update(goals)..where((row) => row.id.equals(id))).write(
    GoalsCompanion(archived: Value(archived), updatedAt: Value(updatedAt)),
  );
}
