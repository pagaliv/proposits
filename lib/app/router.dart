import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:proposits/core/constants/app_routes.dart';
import 'package:proposits/features/auth/domain/auth_controller.dart';
import 'package:proposits/features/auth/presentation/auth_page.dart';
import 'package:proposits/features/goals/presentation/goal_detail_page.dart';
import 'package:proposits/features/goals/presentation/goal_form_page.dart';
import 'package:proposits/features/goals/presentation/goals_list_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Only the web target requires an account; native stays local-first.
  final signedIn =
      !kIsWeb ||
      ref.watch(authControllerProvider.select((state) => state.value != null));
  final authLoading =
      kIsWeb &&
      ref.watch(authControllerProvider.select((state) => state.isLoading));

  return GoRouter(
    initialLocation: AppRoutes.home,
    redirect: (context, state) {
      if (!kIsWeb) return null;
      final atLogin = state.matchedLocation == AppRoutes.login;
      if (authLoading) return atLogin ? null : AppRoutes.login;
      if (!signedIn && !atLogin) return AppRoutes.login;
      if (signedIn && atLogin) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const GoalsListPage(),
      ),
      GoRoute(
        path: AppRoutes.newGoal,
        builder: (context, state) => GoalFormPage(
          initialYear: int.tryParse(state.uri.queryParameters['year'] ?? ''),
        ),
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
}
