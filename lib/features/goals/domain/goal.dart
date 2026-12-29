import 'package:meta/meta.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

@immutable
class Goal {
  const new({
    required this.id,
    required this.title,
    required this.category,
    required this.trackingType,
    required this.year,
    required this.createdAt,
    required this.updatedAt,
    this.motivation,
    this.deadline,
    this.targetValue,
    this.currentValue,
    this.archived = false,
  });

  final String id;
  final String title;
  final GoalCategory category;
  final GoalTrackingType trackingType;
  final int year;
  final String? motivation;
  final DateTime? deadline;
  final num? targetValue;
  final num? currentValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool archived;

  bool get hasTarget =>
      trackingType == GoalTrackingType.numericTarget && targetValue != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Goal &&
          other.id == id &&
          other.title == title &&
          other.category == category &&
          other.trackingType == trackingType &&
          other.year == year &&
          other.motivation == motivation &&
          other.deadline == deadline &&
          other.targetValue == targetValue &&
          other.currentValue == currentValue &&
          other.createdAt == createdAt &&
          other.updatedAt == updatedAt &&
          other.archived == archived;

  @override
  int get hashCode => Object.hash(
    id,
    title,
    category,
    trackingType,
    year,
    motivation,
    deadline,
    targetValue,
    currentValue,
    createdAt,
    updatedAt,
    archived,
  );

  @override
  String toString() => 'Goal($id, $title)';
}
