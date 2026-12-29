import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/constants/app_routes.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';
import 'package:proposits/features/auth/domain/auth_controller.dart';
import 'package:proposits/features/goals/domain/goal_providers.dart';
import 'package:proposits/features/goals/presentation/widgets/archive_goal_action.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_card.dart';
import 'package:proposits/features/goals/presentation/widgets/goals_empty_state.dart';

class GoalsListPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final year = ref.watch(selectedYearProvider);
    final goalsAsync = ref.watch(activeGoalsProvider(year));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              sliver: SliverToBoxAdapter(
                child: _HomeHeader(
                  year: year,
                  onYearChanged: (year) =>
                      ref.read(selectedYearProvider.notifier).year = year,
                  onSignOut: kIsWeb
                      ? () => unawaited(
                          ref.read(authControllerProvider.notifier).signOut(),
                        )
                      : null,
                ),
              ),
            ),
            goalsAsync.when(
              loading: () => const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stackTrace) => SliverFillRemaining(
                hasScrollBody: false,
                child: _GoalsLoadError(
                  onRetry: () => ref.invalidate(activeGoalsProvider(year)),
                ),
              ),
              data: (goals) {
                if (goals.isEmpty) {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: GoalsEmptyState(),
                  );
                }
                return SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    0,
                    AppSpacing.lg,
                    MediaQuery.paddingOf(context).bottom + 104,
                  ),
                  sliver: SliverList.separated(
                    itemCount: goals.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final goal = goals[index];
                      return GoalCard(
                        goal: goal,
                        onTap: () =>
                            context.push(AppRoutes.goalDetail(goal.id)),
                        onEdit: () => context.push(AppRoutes.goalEdit(goal.id)),
                        onArchive: () =>
                            archiveGoalWithFeedback(context, ref, goal),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('${AppRoutes.newGoal}?year=$year'),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.newGoal),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const new({required this.year, required this.onYearChanged, this.onSignOut});

  static const _minYear = 2000;
  static const _maxYear = 2100;

  final int year;
  final ValueChanged<int> onYearChanged;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.homeTitle, style: textTheme.displaySmall),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                l10n.homeSubtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _YearArrow(
                icon: Icons.chevron_left_rounded,
                tooltip: l10n.yearPrevious,
                onPressed: year > _minYear
                    ? () => onYearChanged(year - 1)
                    : null,
              ),
              Text(
                l10n.homeYearBadge(year.toString()),
                style: textTheme.labelMedium?.copyWith(
                  color: colors.primaryInk,
                  fontWeight: FontWeight.w700,
                ),
              ),
              _YearArrow(
                icon: Icons.chevron_right_rounded,
                tooltip: l10n.yearNext,
                onPressed: year < _maxYear
                    ? () => onYearChanged(year + 1)
                    : null,
              ),
            ],
          ),
        ),
        if (onSignOut != null) ...[
          const SizedBox(width: AppSpacing.xxs),
          IconButton(
            onPressed: onSignOut,
            icon: const Icon(Icons.logout_rounded),
            tooltip: l10n.authSignOut,
          ),
        ],
      ],
    );
  }
}

class _YearArrow extends StatelessWidget {
  const new({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 32, height: 32),
      visualDensity: VisualDensity.compact,
      color: colors.primaryInk,
      disabledColor: colors.textSecondary.withValues(alpha: 0.4),
    );
  }
}

class _GoalsLoadError extends StatelessWidget {
  const new({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 40, color: colors.danger),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.goalsLoadError,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              ),
              onPressed: onRetry,
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
