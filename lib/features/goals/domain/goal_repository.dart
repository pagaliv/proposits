import 'package:proposits/features/goals/domain/goal.dart';

abstract interface class GoalRepository {
  Stream<List<Goal>> watchActiveGoals(int year);

  Stream<Goal?> watchGoal(String id);

  Future<Goal?> findGoal(String id);

  Future<void> createGoal(Goal goal);

  Future<void> updateGoal(Goal goal);

  Future<void> archiveGoal(String id);

  Future<void> restoreGoal(String id);
}
