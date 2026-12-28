import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_presentation.dart';

class GoalCard extends StatelessWidget {
  const new({
    required this.goal,
    required this.onTap,
    required this.onEdit,
    required this.onArchive,
    super.key,
  });

  final Goal goal;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onArchive;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final categoryColor = goal.category.color(colors.categories);
    final categorySoft = goal.category.softColor(
      colors.categories,
      isDark: context.isDark,
    );
    final deadline = goal.deadline;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        side: BorderSide(color: colors.borderSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: categorySoft,
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                    ),
                    child: Icon(
                      goal.category.icon,
                      size: 20,
                      color: categoryColor,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal.category.label(l10n).toUpperCase(),
                          style: textTheme.labelSmall?.copyWith(
                            color: categoryColor,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          goal.title,
                          style: textTheme.titleLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<_GoalAction>(
                    tooltip: MaterialLocalizations.of(context).showMenuTooltip,
                    icon: Icon(
                      Icons.more_horiz_rounded,
                      color: colors.textSecondary,
                    ),
                    onSelected: (action) => switch (action) {
                      _GoalAction.edit => onEdit(),
                      _GoalAction.archive => onArchive(),
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: _GoalAction.edit,
                        child: _MenuRow(
                          icon: Icons.edit_outlined,
                          label: l10n.edit,
                        ),
                      ),
                      PopupMenuItem(
                        value: _GoalAction.archive,
                        child: _MenuRow(
                          icon: Icons.archive_outlined,
                          label: l10n.archive,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (deadline != null ||
                        (goal.trackingType == GoalTrackingType.numericTarget &&
                            goal.targetValue != null)) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        children: [
                          if (deadline != null)
                            _MetaPill(
                              icon: Icons.event_outlined,
                              label: GoalFormat.date(context, deadline),
                            ),
                          if (goal.trackingType ==
                                  GoalTrackingType.numericTarget &&
                              goal.targetValue != null)
                            _MetaPill(
                              icon: Icons.trending_up_rounded,
                              label: l10n.goalTargetChip(
                                GoalFormat.number(context, goal.targetValue!),
                              ),
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            child: LinearProgressIndicator(
                              value: 0,
                              minHeight: 6,
                              backgroundColor: colors.surfaceMuted,
                              valueColor: AlwaysStoppedAnimation(categoryColor),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          l10n.goalNoCheckIns,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _GoalAction { edit, archive }

class _MenuRow extends StatelessWidget {
  const new({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Icon(icon, size: 20, color: colors.textSecondary),
        const SizedBox(width: AppSpacing.sm),
        Text(label),
      ],
    );
  }
}

class _MetaPill extends StatelessWidget {
  const new({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.textSecondary),
          const SizedBox(width: AppSpacing.xxs),
          Text(
            label,
            style: context.textTheme.bodySmall?.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
