import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proposits/features/goals/data/dao/goal_dao.dart';
import 'package:proposits/features/goals/data/database/app_database.dart';
import 'package:proposits/features/goals/data/repositories/drift_goal_repository.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

void main() {
  late AppDatabase database;
  late DriftGoalRepository repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = DriftGoalRepository(GoalDao(database));
  });

  tearDown(() => database.close());

  Goal buildGoal({
    String id = 'goal-1',
    String title = 'Correr una media maratón',
    GoalCategory category = GoalCategory.health,
    GoalTrackingType trackingType = GoalTrackingType.habit,
    int year = 2026,
    String? motivation,
    DateTime? deadline,
    num? targetValue,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool archived = false,
  }) {
    final created = createdAt ?? DateTime(2026, 1, 1, 10);
    return Goal(
      id: id,
      title: title,
      category: category,
      trackingType: trackingType,
      year: year,
      motivation: motivation,
      deadline: deadline,
      targetValue: targetValue,
      createdAt: created,
      updatedAt: updatedAt ?? created,
      archived: archived,
    );
  }

  test('createGoal persists every stored field', () async {
    final goal = buildGoal(
      category: GoalCategory.studies,
      trackingType: GoalTrackingType.numericTarget,
      motivation: 'Porque quiero terminar la carrera',
      deadline: DateTime(2026, 6, 30),
      targetValue: 12,
    );

    await repository.createGoal(goal);

    expect(await repository.findGoal(goal.id), goal);
  });

  test('targetValue is only stored for numericTarget goals', () async {
    final habit = buildGoal(id: 'habit', targetValue: 10);
    final target = buildGoal(
      id: 'target',
      trackingType: GoalTrackingType.numericTarget,
      targetValue: 8,
    );

    await repository.createGoal(habit);
    await repository.createGoal(target);

    expect((await repository.findGoal(habit.id))?.targetValue, isNull);
    expect((await repository.findGoal(target.id))?.targetValue, 8);
  });

  test('updateGoal overwrites an existing goal', () async {
    final goal = buildGoal();
    await repository.createGoal(goal);
    final updatedAt = DateTime(2026, 2, 1, 9);
    final edited = buildGoal(
      title: 'Correr una maratón',
      category: GoalCategory.personal,
      trackingType: GoalTrackingType.milestone,
      motivation: 'Nuevo motivo',
      deadline: DateTime(2026, 12, 31),
      updatedAt: updatedAt,
    );

    await repository.updateGoal(edited);

    final stored = await repository.findGoal(goal.id);
    expect(stored, edited);
    expect(stored?.createdAt, goal.createdAt);
  });

  test('archiveGoal marks the goal archived and bumps updatedAt', () async {
    final goal = buildGoal();
    await repository.createGoal(goal);
    final before = DateTime.now().subtract(const Duration(seconds: 1));

    await repository.archiveGoal(goal.id);

    final stored = await repository.findGoal(goal.id);
    expect(stored?.archived, isTrue);
    expect(stored?.updatedAt.isAfter(before), isTrue);
  });

  test('restoreGoal brings an archived goal back to active', () async {
    final goal = buildGoal();
    await repository.createGoal(goal);
    await repository.archiveGoal(goal.id);

    await repository.restoreGoal(goal.id);

    final stored = await repository.findGoal(goal.id);
    expect(stored?.archived, isFalse);
    expect(await repository.watchActiveGoals(2026).first, [stored]);
  });

  test('watchActiveGoals returns active goals newest first', () async {
    final older = buildGoal(id: 'older', createdAt: DateTime(2026));
    final newer = buildGoal(id: 'newer', createdAt: DateTime(2026, 2));
    final archived = buildGoal(
      id: 'archived',
      createdAt: DateTime(2026, 3),
      archived: true,
    );
    await repository.createGoal(older);
    await repository.createGoal(newer);
    await repository.createGoal(archived);

    final goals = await repository.watchActiveGoals(2026).first;

    expect(goals, [newer, older]);
  });

  test('watchActiveGoals only returns goals from the selected year', () async {
    final current = buildGoal(id: 'current');
    final next = buildGoal(id: 'next', year: 2027);
    await repository.createGoal(current);
    await repository.createGoal(next);

    expect(await repository.watchActiveGoals(2026).first, [current]);
    expect(await repository.watchActiveGoals(2027).first, [next]);
    expect(await repository.watchActiveGoals(2025).first, isEmpty);
  });

  test('watchActiveGoals reacts to changes', () async {
    final goal = buildGoal();
    final expectation = expectLater(
      repository.watchActiveGoals(2026),
      emitsInOrder([
        [goal],
        isEmpty,
      ]),
    );

    await repository.createGoal(goal);
    await repository.archiveGoal(goal.id);
    await expectation;
  });

  test('watchGoal emits the goal and reacts to archive', () async {
    final goal = buildGoal();
    await repository.createGoal(goal);

    final expectation = expectLater(
      repository.watchGoal(goal.id),
      emitsInOrder([
        goal,
        isA<Goal>()
            .having((g) => g.archived, 'archived', isTrue)
            .having((g) => g.title, 'title', goal.title),
      ]),
    );

    await repository.archiveGoal(goal.id);
    await expectation;
  });

  test('findGoal and watchGoal return null for unknown ids', () async {
    expect(await repository.findGoal('missing'), isNull);
    expect(await repository.watchGoal('missing').first, isNull);
  });

  test('migrates v1 rows to the year of their createdAt', () async {
    await database.close();
    final seconds =
        DateTime.utc(2025, 6, 15, 10).millisecondsSinceEpoch ~/ 1000;
    final legacy = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw
            ..execute('''
              CREATE TABLE goals (
                id TEXT NOT NULL,
                title TEXT NOT NULL,
                category TEXT NOT NULL,
                tracking_type TEXT NOT NULL,
                motivation TEXT NULL,
                deadline INTEGER NULL,
                target_value REAL NULL,
                created_at INTEGER NOT NULL,
                updated_at INTEGER NOT NULL,
                archived INTEGER NOT NULL DEFAULT 0,
                PRIMARY KEY (id)
              )
            ''')
            ..execute(
              'INSERT INTO goals (id, title, category, tracking_type, '
              'created_at, updated_at, archived) '
              'VALUES (?, ?, ?, ?, ?, ?, ?)',
              [
                'legacy',
                'Meta antigua',
                'personal',
                'habit',
                seconds,
                seconds,
                0,
              ],
            )
            ..execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(legacy.close);
    final legacyRepository = DriftGoalRepository(GoalDao(legacy));

    final stored = await legacyRepository.findGoal('legacy');

    expect(stored?.year, 2025);
    expect(await legacyRepository.watchActiveGoals(2025).first, [stored]);
  });
}
