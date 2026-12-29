import 'package:flutter_test/flutter_test.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

void main() {
  Goal buildGoal({
    GoalTrackingType trackingType = GoalTrackingType.habit,
    int year = 2026,
    num? targetValue,
    String? title,
  }) {
    final createdAt = DateTime(2026);
    return Goal(
      id: 'goal-1',
      title: title ?? 'Aprender piano',
      category: GoalCategory.personal,
      trackingType: trackingType,
      year: year,
      targetValue: targetValue,
      createdAt: createdAt,
      updatedAt: createdAt,
    );
  }

  group('hasTarget', () {
    test('is true only for numericTarget with a target value', () {
      expect(
        buildGoal(
          trackingType: GoalTrackingType.numericTarget,
          targetValue: 30,
        ).hasTarget,
        isTrue,
      );
      expect(
        buildGoal(trackingType: GoalTrackingType.numericTarget).hasTarget,
        isFalse,
      );
      expect(buildGoal(targetValue: 30).hasTarget, isFalse);
      expect(buildGoal().hasTarget, isFalse);
    });
  });

  group('equality', () {
    test('two goals with identical fields are equal', () {
      final first = buildGoal(targetValue: 5);
      final second = buildGoal(targetValue: 5);

      expect(first, second);
      expect(first.hashCode, second.hashCode);
    });

    test('goals differing in any field are not equal', () {
      final base = buildGoal();

      expect(base == buildGoal(title: 'Otro'), isFalse);
      expect(
        base == buildGoal(trackingType: GoalTrackingType.numericTarget),
        isFalse,
      );
      expect(base == buildGoal(targetValue: 5), isFalse);
      expect(base == buildGoal(year: 2027), isFalse);
    });
  });

  group('storage enums', () {
    test('GoalCategory.fromStorage round-trips known names', () {
      for (final category in GoalCategory.values) {
        expect(GoalCategory.fromStorage(category.name), category);
      }
    });

    test('GoalCategory.fromStorage falls back to personal', () {
      expect(GoalCategory.fromStorage('unknown'), GoalCategory.personal);
    });

    test('GoalTrackingType.fromStorage round-trips known names', () {
      for (final type in GoalTrackingType.values) {
        expect(GoalTrackingType.fromStorage(type.name), type);
      }
    });

    test('GoalTrackingType.fromStorage falls back to mixed', () {
      expect(GoalTrackingType.fromStorage('unknown'), GoalTrackingType.mixed);
    });
  });
}
