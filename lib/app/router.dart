import 'package:go_router/go_router.dart';
import 'package:proposits/core/constants/app_routes.dart';
import 'package:proposits/features/goals/presentation/goal_detail_page.dart';
import 'package:proposits/features/goals/presentation/goal_form_page.dart';
import 'package:proposits/features/goals/presentation/goals_list_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const GoalsListPage(),
    ),
    GoRoute(
      path: AppRoutes.newGoal,
      builder: (context, state) => const GoalFormPage(),
    ),
    GoRoute(
      path: AppRoutes.goalDetailPattern,
      builder: (context, state) =>
          GoalDetailPage(goalId: state.pathParameters['id']!),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (context, state) =>
              GoalFormPage(goalId: state.pathParameters['id']),
        ),
      ],
    ),
  ],
);
