enum GoalTrackingType {
  habit,
  numericTarget,
  milestone,
  mixed;

  static GoalTrackingType fromStorage(String value) =>
      values.firstWhere((type) => type.name == value, orElse: () => mixed);
}
