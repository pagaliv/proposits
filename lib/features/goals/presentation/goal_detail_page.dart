import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/constants/app_routes.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_providers.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';
import 'package:proposits/features/goals/presentation/widgets/archive_goal_action.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_not_found_view.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_presentation.dart';

class GoalDetailPage extends ConsumerWidget {
  const new({required this.goalId, super.key});

  final String goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final goalAsync = ref.watch(goalProvider(goalId));
    final goal = goalAsync.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.goalDetailTitle),
        actions: [
          if (goal != null) ...[
            IconButton(
              onPressed: () => context.push(AppRoutes.goalEdit(goal.id)),
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.edit,
            ),
            IconButton(
              onPressed: () => _archive(context, ref, goal),
              icon: const Icon(Icons.archive_outlined),
              tooltip: l10n.archive,
            ),
            const SizedBox(width: AppSpacing.xxs),
          ],
        ],
      ),
      body: SafeArea(
        top: false,
        child: goalAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                l10n.goalsLoadError,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge,
              ),
            ),
          ),
          data: (goal) => goal == null
              ? const GoalNotFoundView()
              : _GoalDetailView(goal: goal),
        ),
      ),
    );
  }

  Future<void> _archive(BuildContext context, WidgetRef ref, Goal goal) async {
    final archived = await archiveGoalWithFeedback(context, ref, goal);
    if (archived && context.mounted) context.pop();
  }
}

class _GoalDetailView extends StatelessWidget {
  const new({required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final categoryColor = goal.category.color(colors.categories);
    final deadline = goal.deadline;
    final motivation = goal.motivation;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              _Badge(
                icon: goal.category.icon,
                label: goal.category.label(l10n),
                foreground: categoryColor,
                background: goal.category.softColor(
                  colors.categories,
                  isDark: context.isDark,
                ),
              ),
              _Badge(
                icon: goal.trackingType.icon,
                label: goal.trackingType.label(l10n),
                foreground: colors.secondary,
                background: colors.secondarySoft,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(goal.title, style: textTheme.headlineMedium),
          if (motivation != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.detailMotivationTitle,
              style: textTheme.labelMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadii.md),
                border: Border.all(color: colors.borderSoft),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.format_quote_rounded,
                    size: 20,
                    color: colors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(motivation, style: textTheme.bodyLarge)),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          _DetailRow(
            icon: Icons.calendar_month_outlined,
            label: l10n.detailYearLabel,
            value: '${goal.year}',
          ),
          const SizedBox(height: AppSpacing.sm),
          _DetailRow(
            icon: Icons.event_outlined,
            label: l10n.detailDeadlineLabel,
            value: deadline == null
                ? l10n.detailNoDeadline
                : GoalFormat.date(context, deadline),
          ),
          if (goal.trackingType == GoalTrackingType.numericTarget &&
              goal.targetValue != null) ...[
            const SizedBox(height: AppSpacing.sm),
            _DetailRow(
              icon: Icons.trending_up_rounded,
              label: l10n.detailTargetLabel,
              value: GoalFormat.number(context, goal.targetValue!),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.detailProgressTitle, style: textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: colors.borderSoft),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: colors.surfaceMuted,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.insights_rounded,
                    size: 26,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.detailCheckInsPlaceholder,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.foreground,
    required this.background,
  });

  final IconData icon;
  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: 6),
          Text(
            label,
            style: context.textTheme.labelMedium?.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const new({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = context.textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: colors.textSecondary),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: textTheme.bodyLarge),
            ],
          ),
        ),
      ],
    );
  }
}
