enum GoalCategory {
  health,
  money,
  studies,
  work,
  personal;

  static GoalCategory fromStorage(String value) => values.firstWhere(
    (category) => category.name == value,
    orElse: () => personal,
  );
}
