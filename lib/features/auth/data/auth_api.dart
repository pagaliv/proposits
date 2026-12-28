import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:proposits/features/auth/domain/auth_session.dart';

enum AuthErrorCode {
  invalidCredentials,
  emailNotConfirmed,
  emailInUse,
  weakPassword,
  invalidEmail,
  rateLimited,
  network,
  notConfigured,
  unknown,
}

class AuthException implements Exception {
  const new(this.code, [this.detail]);

  final AuthErrorCode code;
  final String? detail;

  @override
  String toString() => 'AuthException($code)';
}

class AuthSignUpResult {
  const new({required this.session, required this.needsEmailConfirmation});

  final AuthSession? session;
  final bool needsEmailConfirmation;
}

class AuthApi {
  new({required this._client, required String baseUrl, required this._anonKey})
    : _baseUrl = baseUrl.replaceFirst(RegExp(r'/+$'), '');

  static const _timeout = Duration(seconds: 15);

  final http.Client _client;
  final String _baseUrl;
  final String _anonKey;

  Future<AuthSignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    _ensureConfigured();
    final response = await _post(
      _url('/auth/v1/signup'),
      body: {'email': email, 'password': password},
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _errorFrom(response);
    }
    final body = _decodeMap(response.body);
    if (body['access_token'] is String) {
      return AuthSignUpResult(
        session: _sessionFrom(body),
        needsEmailConfirmation: false,
      );
    }
    return const AuthSignUpResult(session: null, needsEmailConfirmation: true);
  }

  Future<AuthSession> signIn({
    required String email,
    required String password,
  }) async {
    _ensureConfigured();
    final response = await _post(
      _url('/auth/v1/token', {'grant_type': 'password'}),
      body: {'email': email, 'password': password},
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _errorFrom(response);
    }
    return _sessionFrom(_decodeMap(response.body));
  }

  Future<AuthSession> refresh(
    String refreshToken, {
    String? fallbackEmail,
  }) async {
    _ensureConfigured();
    final response = await _post(
      _url('/auth/v1/token', {'grant_type': 'refresh_token'}),
      body: {'refresh_token': refreshToken},
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _errorFrom(response);
    }
    return _sessionFrom(
      _decodeMap(response.body),
      fallbackEmail: fallbackEmail,
    );
  }

  Future<void> signOut(String accessToken) async {
    if (!_isConfigured) return;
    try {
      await _client
          .post(
            _url('/auth/v1/logout'),
            headers: _headers(accessToken: accessToken),
          )
          .timeout(_timeout);
    } on Exception {
      // Local session is already cleared; remote logout is best effort.
    }
  }

  bool get _isConfigured => _baseUrl.isNotEmpty && _anonKey.isNotEmpty;

  void _ensureConfigured() {
    if (!_isConfigured) {
      throw const AuthException(AuthErrorCode.notConfigured);
    }
  }

  Uri _url(String path, [Map<String, String>? query]) =>
      Uri.parse('$_baseUrl$path').replace(queryParameters: query);

  Map<String, String> _headers({String? accessToken}) => {
    'apikey': _anonKey,
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (accessToken != null) 'Authorization': 'Bearer $accessToken',
  };

  Future<http.Response> _post(
    Uri url, {
    required Map<String, Object?> body,
  }) async {
    try {
      return await _client
          .post(url, headers: _headers(), body: jsonEncode(body))
          .timeout(_timeout);
    } on Exception {
      throw const AuthException(AuthErrorCode.network);
    }
  }

  AuthSession _sessionFrom(Map<String, Object?> json, {String? fallbackEmail}) {
    final accessToken = json['access_token'];
    final refreshToken = json['refresh_token'];
    if (accessToken is! String || refreshToken is! String) {
      throw const AuthException(AuthErrorCode.unknown);
    }
    final expiresIn = json['expires_in'];
    final user = _asMap(json['user']);
    final email = user?['email'];
    return AuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiresAt: DateTime.now().add(
        Duration(seconds: expiresIn is num ? expiresIn.toInt() : 3600),
      ),
      email: email is String ? email : fallbackEmail ?? '',
    );
  }

  static Map<String, Object?> _decodeMap(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) return Map<String, Object?>.from(decoded);
    } on Exception {
      // Fall through to the generic error below.
    }
    throw const AuthException(AuthErrorCode.unknown);
  }

  static Map<String, Object?>? _asMap(Object? value) =>
      value is Map ? Map<String, Object?>.from(value) : null;

  AuthException _errorFrom(http.Response response) {
    var code = '';
    var message = '';
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map) {
        final body = Map<String, Object?>.from(decoded);
        code = '${body['error_code'] ?? body['error'] ?? ''}';
        final rawMessage =
            body['msg'] ?? body['error_description'] ?? body['message'];
        message = rawMessage is String ? rawMessage : '';
      }
    } on Exception {
      // Keep the status-based fallback.
    }
    final lower = '$code $message'.toLowerCase();
    if (response.statusCode == 429 || lower.contains('rate limit')) {
      return const AuthException(AuthErrorCode.rateLimited);
    }
    if (lower.contains('invalid_credentials') ||
        lower.contains('invalid login credentials') ||
        lower.contains('invalid_grant')) {
      return const AuthException(AuthErrorCode.invalidCredentials);
    }
    if (lower.contains('email_not_confirmed') ||
        lower.contains('email not confirmed')) {
      return const AuthException(AuthErrorCode.emailNotConfirmed);
    }
    if (lower.contains('user_already_exists') ||
        lower.contains('already registered') ||
        lower.contains('already been registered')) {
      return const AuthException(AuthErrorCode.emailInUse);
    }
    if (lower.contains('weak_password') ||
        lower.contains('password should be')) {
      return const AuthException(AuthErrorCode.weakPassword);
    }
    if (lower.contains('email_address_invalid') ||
        lower.contains('unable to validate email') ||
        lower.contains('invalid email')) {
      return const AuthException(AuthErrorCode.invalidEmail);
    }
    return AuthException(AuthErrorCode.unknown, message);
  }
}
