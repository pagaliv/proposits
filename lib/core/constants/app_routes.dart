abstract final class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const newGoal = '/goals/new';
  static const goalDetailPattern = '/goals/:id';

  static String goalDetail(String id) => '/goals/$id';
  static String goalEdit(String id) => '/goals/$id/edit';
}
