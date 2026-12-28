import 'package:proposits/features/goals/data/dao/goal_dao.dart';
import 'package:proposits/features/goals/data/database/app_database.dart';
import 'package:proposits/features/goals/data/repositories/drift_goal_repository.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_providers.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}

@Riverpod(keepAlive: true)
GoalDao goalDao(Ref ref) => GoalDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
GoalRepository goalRepository(Ref ref) =>
    DriftGoalRepository(ref.watch(goalDaoProvider));

@riverpod
Stream<List<Goal>> activeGoals(Ref ref) =>
    ref.watch(goalRepositoryProvider).watchActiveGoals();

@riverpod
Stream<Goal?> goal(Ref ref, String id) =>
    ref.watch(goalRepositoryProvider).watchGoal(id);

@riverpod
Future<Goal?> editableGoal(Ref ref, String id) =>
    ref.watch(goalRepositoryProvider).findGoal(id);
