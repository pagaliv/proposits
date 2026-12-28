import 'dart:convert';

import 'package:proposits/features/auth/domain/auth_session.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionStore {
  new({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _key = 'auth_session';

  final SharedPreferencesAsync _preferences;

  Future<AuthSession?> read() async {
    final raw = await _preferences.getString(_key);
    if (raw == null) return null;
    try {
      return AuthSession.fromJson(jsonDecode(raw) as Map<String, Object?>);
    } on Exception {
      await clear();
      return null;
    }
  }

  Future<void> save(AuthSession session) =>
      _preferences.setString(_key, jsonEncode(session.toJson()));

  Future<void> clear() => _preferences.remove(_key);
}
