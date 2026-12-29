import 'package:flutter/foundation.dart';
import 'package:proposits/core/config/supabase_config.dart';
import 'package:proposits/core/network/http_client_provider.dart';
import 'package:proposits/features/auth/domain/auth_controller.dart';
import 'package:proposits/features/goals/data/dao/goal_dao.dart';
import 'package:proposits/features/goals/data/database/app_database.dart';
import 'package:proposits/features/goals/data/repositories/drift_goal_repository.dart';
import 'package:proposits/features/goals/data/repositories/supabase_goal_repository.dart';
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
GoalRepository goalRepository(Ref ref) {
  // On the web goals live in the signed-in Supabase account; native keeps
  // the local-first SQLite database.
  if (kIsWeb) {
    return SupabaseGoalRepository(
      client: ref.watch(httpClientProvider),
      baseUrl: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
      accessToken: ({forceRefresh = false}) => ref
          .read(authControllerProvider.notifier)
          .accessToken(forceRefresh: forceRefresh),
    );
  }
  return DriftGoalRepository(ref.watch(goalDaoProvider));
}

@Riverpod(keepAlive: true)
class SelectedYear extends _$SelectedYear {
  @override
  int build() => DateTime.now().year;

  int get year => state;
  set year(int value) => state = value;
}

@riverpod
Stream<List<Goal>> activeGoals(Ref ref, int year) =>
    ref.watch(goalRepositoryProvider).watchActiveGoals(year);

@riverpod
Stream<Goal?> goal(Ref ref, String id) =>
    ref.watch(goalRepositoryProvider).watchGoal(id);

@riverpod
Future<Goal?> editableGoal(Ref ref, String id) =>
    ref.watch(goalRepositoryProvider).findGoal(id);
