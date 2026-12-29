import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:proposits/features/goals/data/repositories/supabase_goal_repository.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

void main() {
  const baseUrl = 'https://example.supabase.co';
  const anonKey = 'anon-key';
  const id = '11111111-1111-4111-8111-111111111111';

  Map<String, Object?> goalJson({
    String title = 'Correr una media maratón',
    bool archived = false,
  }) => {
    'id': id,
    'user_id': 'user-1',
    'title': title,
    'category': 'health',
    'tracking_type': 'numericTarget',
    'year': 2027,
    'motivation': 'Porque quiero terminar la carrera',
    'deadline': '2026-06-30',
    'target_value': 21.1,
    'created_at': '2026-01-01T09:00:00.000Z',
    'updated_at': '2026-01-02T09:00:00.000Z',
    'archived': archived,
  };

  Goal buildGoal({
    DateTime? createdAt,
    DateTime? updatedAt,
    bool archived = false,
  }) {
    final created = createdAt ?? DateTime.utc(2026, 1, 1, 9);
    return Goal(
      id: id,
      title: 'Correr una media maratón',
      category: GoalCategory.health,
      trackingType: GoalTrackingType.numericTarget,
      year: 2027,
      motivation: 'Porque quiero terminar la carrera',
      deadline: DateTime(2026, 6, 30),
      targetValue: 21.1,
      createdAt: created.toLocal(),
      updatedAt: (updatedAt ?? DateTime.utc(2026, 1, 2, 9)).toLocal(),
      archived: archived,
    );
  }

  test('createGoal posts the goal with auth headers and no user_id', () async {
    late http.Request captured;
    final repository = SupabaseGoalRepository(
      client: MockClient((request) async {
        captured = request;
        return http.Response('', 201);
      }),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async => 'token-1',
    );

    await repository.createGoal(buildGoal());

    expect(captured.method, 'POST');
    expect(captured.url.toString(), '$baseUrl/rest/v1/goals');
    expect(captured.headers['apikey'], anonKey);
    expect(captured.headers['Authorization'], 'Bearer token-1');
    final body = jsonDecode(captured.body) as Map<String, Object?>;
    expect(body['id'], id);
    expect(body['title'], 'Correr una media maratón');
    expect(body['category'], 'health');
    expect(body['tracking_type'], 'numericTarget');
    expect(body['year'], 2027);
    expect(body['deadline'], '2026-06-30');
    expect(body['target_value'], 21.1);
    expect(body.containsKey('user_id'), isFalse);
  });

  test('findGoal maps the remote row into a Goal', () async {
    final repository = SupabaseGoalRepository(
      client: MockClient((request) async {
        expect(request.url.queryParameters['id'], 'eq.$id');
        return http.Response(jsonEncode([goalJson()]), 200);
      }),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async => 'token-1',
    );

    expect(await repository.findGoal(id), buildGoal());
  });

  test('findGoal returns null when the row does not exist', () async {
    final repository = SupabaseGoalRepository(
      client: MockClient((_) async => http.Response('[]', 200)),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async => 'token-1',
    );

    expect(await repository.findGoal(id), isNull);
  });

  test('updateGoal patches without sending id or user_id', () async {
    late http.Request captured;
    final repository = SupabaseGoalRepository(
      client: MockClient((request) async {
        captured = request;
        return http.Response('', 204);
      }),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async => 'token-1',
    );

    await repository.updateGoal(buildGoal());

    expect(captured.method, 'PATCH');
    expect(captured.url.queryParameters['id'], 'eq.$id');
    final body = jsonDecode(captured.body) as Map<String, Object?>;
    expect(body.containsKey('id'), isFalse);
    expect(body.containsKey('user_id'), isFalse);
    expect(body['title'], 'Correr una media maratón');
  });

  test('archiveGoal patches archived and updated_at', () async {
    late http.Request captured;
    final repository = SupabaseGoalRepository(
      client: MockClient((request) async {
        captured = request;
        return http.Response('', 204);
      }),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async => 'token-1',
    );

    await repository.archiveGoal(id);

    expect(captured.method, 'PATCH');
    expect(captured.url.queryParameters['id'], 'eq.$id');
    final body = jsonDecode(captured.body) as Map<String, Object?>;
    expect(body['archived'], isTrue);
    expect(body['updated_at'], isA<String>());
  });

  test('retries once with a refreshed token after a 401', () async {
    var calls = 0;
    final repository = SupabaseGoalRepository(
      client: MockClient((request) async {
        calls++;
        if (calls == 1) return http.Response('unauthorized', 401);
        expect(request.headers['Authorization'], 'Bearer fresh');
        return http.Response(jsonEncode([goalJson()]), 200);
      }),
      baseUrl: baseUrl,
      anonKey: anonKey,
      accessToken: ({forceRefresh = false}) async =>
          forceRefresh ? 'fresh' : 'stale',
    );

    final goals = await repository.findGoal(id).then((goal) => [goal]);

    expect(calls, 2);
    expect(goals.single?.title, 'Correr una media maratón');
  });

  test(
    'watchActiveGoals queries active goals and reacts to mutations',
    () async {
      Map<String, Object?>? stored;
      final repository = SupabaseGoalRepository(
        client: MockClient((request) async {
          if (request.method == 'POST') {
            stored = jsonDecode(request.body) as Map<String, Object?>;
            return http.Response('', 201);
          }
          if (request.method == 'GET') {
            expect(request.url.queryParameters['archived'], 'eq.false');
            expect(request.url.queryParameters['year'], 'eq.2027');
            expect(request.url.queryParameters['order'], 'created_at.desc');
            return http.Response(
              jsonEncode(
                stored == null
                    ? []
                    : [goalJson(archived: stored!['archived'] == true)],
              ),
              200,
            );
          }
          return http.Response('', 204);
        }),
        baseUrl: baseUrl,
        anonKey: anonKey,
        accessToken: ({forceRefresh = false}) async => 'token-1',
        pollInterval: const Duration(hours: 1),
      );

      final expectation = expectLater(
        repository.watchActiveGoals(2027),
        emitsInOrder([isEmpty, hasLength(1)]),
      );

      await Future<void>.delayed(const Duration(milliseconds: 10));
      await repository.createGoal(buildGoal());
      await expectation;
    },
  );
}
