import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/theme/app_colors.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';
import 'package:proposits/l10n/generated/app_localizations.dart';

extension GoalCategoryPresentation on GoalCategory {
  String label(AppLocalizations l10n) => switch (this) {
    GoalCategory.health => l10n.categoryHealth,
    GoalCategory.money => l10n.categoryMoney,
    GoalCategory.studies => l10n.categoryStudies,
    GoalCategory.work => l10n.categoryWork,
    GoalCategory.personal => l10n.categoryPersonal,
  };

  IconData get icon => switch (this) {
    GoalCategory.health => Icons.favorite_outline_rounded,
    GoalCategory.money => Icons.savings_outlined,
    GoalCategory.studies => Icons.menu_book_outlined,
    GoalCategory.work => Icons.work_outline_rounded,
    GoalCategory.personal => Icons.spa_outlined,
  };

  Color color(GoalCategoryColors colors) => switch (this) {
    GoalCategory.health => colors.health,
    GoalCategory.money => colors.money,
    GoalCategory.studies => colors.studies,
    GoalCategory.work => colors.work,
    GoalCategory.personal => colors.personal,
  };

  Color softColor(GoalCategoryColors colors, {required bool isDark}) =>
      color(colors).withValues(alpha: isDark ? 0.22 : 0.13);
}

extension GoalTrackingTypePresentation on GoalTrackingType {
  String label(AppLocalizations l10n) => switch (this) {
    GoalTrackingType.habit => l10n.trackingHabit,
    GoalTrackingType.numericTarget => l10n.trackingNumericTarget,
    GoalTrackingType.milestone => l10n.trackingMilestone,
    GoalTrackingType.mixed => l10n.trackingMixed,
  };

  IconData get icon => switch (this) {
    GoalTrackingType.habit => Icons.repeat_rounded,
    GoalTrackingType.numericTarget => Icons.trending_up_rounded,
    GoalTrackingType.milestone => Icons.flag_outlined,
    GoalTrackingType.mixed => Icons.layers_outlined,
  };
}

abstract final class GoalFormat {
  static String date(BuildContext context, DateTime value) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DateFormat.yMMMd(locale).format(value);
  }

  static String number(BuildContext context, num value) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final separator = NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
    final raw = value == value.roundToDouble()
        ? value.round().toString()
        : value.toString();
    // No grouping: the same text is fed back into the form's target field.
    return raw.replaceAll('.', separator);
  }
}
