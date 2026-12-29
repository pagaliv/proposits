import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_repository.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';

typedef AccessTokenProvider = Future<String?> Function({bool forceRefresh});

class GoalSyncException implements Exception {
  const new(this.statusCode, this.body);

  final int statusCode;
  final String body;

  @override
  String toString() => 'GoalSyncException($statusCode)';
}

class SupabaseGoalRepository implements GoalRepository {
  new({
    required this._client,
    required String baseUrl,
    required this._anonKey,
    required this._accessToken,
    this.pollInterval = const Duration(seconds: 5),
  }) : _baseUrl = baseUrl.replaceFirst(RegExp(r'/+$'), '');

  final http.Client _client;
  final String _baseUrl;
  final String _anonKey;
  final AccessTokenProvider _accessToken;
  final Duration pollInterval;
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<List<Goal>> watchActiveGoals(int year) =>
      _watch(() => _fetchActive(year));

  @override
  Stream<Goal?> watchGoal(String id) => _watch(() => _fetchGoal(id));

  @override
  Future<Goal?> findGoal(String id) => _fetchGoal(id);

  @override
  Future<void> createGoal(Goal goal) async {
    await _request(
      (token) => _client.post(
        _endpoint(),
        headers: _headers(token, json: true),
        body: jsonEncode(_toJson(goal)),
      ),
    );
    _notify();
  }

  @override
  Future<void> updateGoal(Goal goal) async {
    await _request(
      (token) => _client.patch(
        _endpoint({'id': 'eq.${goal.id}'}),
        headers: _headers(token, json: true),
        body: jsonEncode(_toJson(goal, includeId: false)),
      ),
    );
    _notify();
  }

  @override
  Future<void> archiveGoal(String id) => _setArchived(id, archived: true);

  @override
  Future<void> restoreGoal(String id) => _setArchived(id, archived: false);

  Future<void> _setArchived(String id, {required bool archived}) async {
    final now = DateTime.now().toUtc().toIso8601String();
    await _request(
      (token) => _client.patch(
        _endpoint({'id': 'eq.$id'}),
        headers: _headers(token, json: true),
        body: jsonEncode({'archived': archived, 'updated_at': now}),
      ),
    );
    _notify();
  }

  Future<List<Goal>> _fetchActive(int year) async {
    final response = await _request(
      (token) => _client.get(
        _endpoint({
          'select': '*',
          'archived': 'eq.false',
          'year': 'eq.$year',
          'order': 'created_at.desc',
        }),
        headers: _headers(token),
      ),
    );
    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const GoalSyncException(500, 'Expected a JSON array');
    }
    return [for (final item in decoded) _fromJson(_requireMap(item))];
  }

  Future<Goal?> _fetchGoal(String id) async {
    final response = await _request(
      (token) => _client.get(
        _endpoint({'select': '*', 'id': 'eq.$id'}),
        headers: _headers(token),
      ),
    );
    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const GoalSyncException(500, 'Expected a JSON array');
    }
    if (decoded.isEmpty) return null;
    return _fromJson(_requireMap(decoded.first));
  }

  Future<http.Response> _request(
    Future<http.Response> Function(String token) send,
  ) async {
    final token = await _accessToken();
    if (token == null) throw const GoalSyncException(401, 'Not signed in');
    var response = await send(token);
    if (response.statusCode == 401) {
      final refreshed = await _accessToken(forceRefresh: true);
      if (refreshed == null) {
        throw const GoalSyncException(401, 'Not signed in');
      }
      response = await send(refreshed);
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw GoalSyncException(response.statusCode, response.body);
    }
    return response;
  }

  Uri _endpoint([Map<String, String>? query]) =>
      Uri.parse('$_baseUrl/rest/v1/goals').replace(queryParameters: query);

  Map<String, String> _headers(String token, {bool json = false}) => {
    'apikey': _anonKey,
    'Authorization': 'Bearer $token',
    'Accept': 'application/json',
    if (json) 'Content-Type': 'application/json',
  };

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }

  Stream<T> _watch<T>(Future<T> Function() fetch) {
    late StreamController<T> controller;
    Timer? timer;
    StreamSubscription<void>? changes;
    var hasValue = false;

    Future<void> refresh() async {
      try {
        final value = await fetch();
        hasValue = true;
        if (!controller.isClosed) controller.add(value);
      } on Exception catch (error, stackTrace) {
        // Keep showing the last good data if a background poll fails.
        if (!hasValue && !controller.isClosed) {
          controller.addError(error, stackTrace);
        }
      }
    }

    controller = StreamController<T>(
      onListen: () {
        unawaited(refresh());
        timer = Timer.periodic(pollInterval, (_) => unawaited(refresh()));
        changes = _changes.stream.listen((_) => unawaited(refresh()));
      },
      onCancel: () async {
        timer?.cancel();
        await changes?.cancel();
      },
    );
    return controller.stream;
  }

  Goal _fromJson(Map<String, Object?> json) {
    final trackingType = GoalTrackingType.fromStorage(
      json['tracking_type']! as String,
    );
    final deadline = json['deadline'];
    final targetValue = json['target_value'];
    final createdAt = DateTime.parse(json['created_at']! as String).toLocal();
    final year = json['year'];
    return Goal(
      id: json['id']! as String,
      title: json['title']! as String,
      category: GoalCategory.fromStorage(json['category']! as String),
      trackingType: trackingType,
      year: year is num ? year.toInt() : createdAt.year,
      motivation: json['motivation'] as String?,
      deadline: deadline is String ? DateTime.parse(deadline) : null,
      targetValue:
          trackingType == GoalTrackingType.numericTarget && targetValue is num
          ? targetValue
          : null,
      createdAt: createdAt,
      updatedAt: DateTime.parse(json['updated_at']! as String).toLocal(),
      archived: json['archived'] == true,
    );
  }

  Map<String, Object?> _toJson(Goal goal, {bool includeId = true}) => {
    if (includeId) 'id': goal.id,
    'title': goal.title,
    'category': goal.category.name,
    'tracking_type': goal.trackingType.name,
    'year': goal.year,
    'motivation': goal.motivation,
    'deadline': goal.deadline == null ? null : _formatDate(goal.deadline!),
    'target_value': goal.hasTarget ? goal.targetValue?.toDouble() : null,
    'created_at': goal.createdAt.toUtc().toIso8601String(),
    'updated_at': goal.updatedAt.toUtc().toIso8601String(),
    'archived': goal.archived,
  };

  static String _formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static Map<String, Object?> _requireMap(Object? value) {
    if (value is Map) return Map<String, Object?>.from(value);
    throw const FormatException('Expected a JSON object');
  }
}
