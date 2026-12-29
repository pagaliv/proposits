import 'package:drift/drift.dart';
import 'package:proposits/features/goals/data/dao/goal_dao.dart';
import 'package:proposits/features/goals/data/database/app_database.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_repository.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

class DriftGoalRepository implements GoalRepository {
  new(this._dao);

  final GoalDao _dao;

  @override
  Stream<List<Goal>> watchActiveGoals(int year) =>
      _dao.watchActive(year).map((rows) => rows.map(_toDomain).toList());

  @override
  Stream<Goal?> watchGoal(String id) =>
      _dao.watchById(id).map((row) => row == null ? null : _toDomain(row));

  @override
  Future<Goal?> findGoal(String id) async {
    final row = await _dao.findById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<void> createGoal(Goal goal) => _dao.upsert(_toCompanion(goal));

  @override
  Future<void> updateGoal(Goal goal) => _dao.upsert(_toCompanion(goal));

  @override
  Future<void> archiveGoal(String id) =>
      _dao.archive(id, DateTime.now()).then((_) {});

  @override
  Future<void> restoreGoal(String id) =>
      _dao.restore(id, DateTime.now()).then((_) {});

  Goal _toDomain(GoalRow row) => Goal(
    id: row.id,
    title: row.title,
    category: GoalCategory.fromStorage(row.category),
    trackingType: GoalTrackingType.fromStorage(row.trackingType),
    year: row.year,
    motivation: row.motivation,
    deadline: row.deadline,
    targetValue: row.targetValue,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    archived: row.archived,
  );

  GoalsCompanion _toCompanion(Goal goal) => GoalsCompanion(
    id: Value(goal.id),
    title: Value(goal.title),
    category: Value(goal.category.name),
    trackingType: Value(goal.trackingType.name),
    year: Value(goal.year),
    motivation: Value(goal.motivation),
    deadline: Value(goal.deadline),
    targetValue: Value(goal.hasTarget ? goal.targetValue?.toDouble() : null),
    createdAt: Value(goal.createdAt),
    updatedAt: Value(goal.updatedAt),
    archived: Value(goal.archived),
  );
}
