import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:proposits/features/auth/data/auth_api.dart';

void main() {
  const baseUrl = 'https://example.supabase.co';
  const anonKey = 'anon-key';

  Map<String, Object?> sessionJson() => {
    'access_token': 'access-1',
    'refresh_token': 'refresh-1',
    'expires_in': 3600,
    'user': {'email': 'pablo@example.com'},
  };

  test('signIn parses the session and sends anon key headers', () async {
    late http.Request captured;
    final api = AuthApi(
      client: MockClient((request) async {
        captured = request;
        return http.Response(jsonEncode(sessionJson()), 200);
      }),
      baseUrl: 'https://example.supabase.co/',
      anonKey: anonKey,
    );

    final session = await api.signIn(
      email: 'pablo@example.com',
      password: 'secret123',
    );

    expect(
      captured.url.toString(),
      '$baseUrl/auth/v1/token?grant_type=password',
    );
    expect(captured.headers['apikey'], anonKey);
    final body = jsonDecode(captured.body) as Map<String, Object?>;
    expect(body['email'], 'pablo@example.com');
    expect(session.accessToken, 'access-1');
    expect(session.refreshToken, 'refresh-1');
    expect(session.email, 'pablo@example.com');
    expect(session.isExpired, isFalse);
  });

  test('signIn maps invalid credentials', () async {
    final api = AuthApi(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode({
            'error': 'invalid_grant',
            'error_code': 'invalid_credentials',
            'msg': 'Invalid login credentials',
          }),
          400,
        ),
      ),
      baseUrl: baseUrl,
      anonKey: anonKey,
    );

    await expectLater(
      api.signIn(email: 'pablo@example.com', password: 'wrong'),
      throwsA(
        isA<AuthException>().having(
          (error) => error.code,
          'code',
          AuthErrorCode.invalidCredentials,
        ),
      ),
    );
  });

  test(
    'signUp reports pending email confirmation when no session is returned',
    () async {
      final api = AuthApi(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'id': 'user-1', 'email': 'pablo@example.com'}),
            200,
          ),
        ),
        baseUrl: baseUrl,
        anonKey: anonKey,
      );

      final result = await api.signUp(
        email: 'pablo@example.com',
        password: 'secret123',
      );

      expect(result.session, isNull);
      expect(result.needsEmailConfirmation, isTrue);
    },
  );

  test('refresh keeps the previous email if the response omits it', () async {
    final api = AuthApi(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode({
            'access_token': 'access-2',
            'refresh_token': 'refresh-2',
            'expires_in': 3600,
          }),
          200,
        ),
      ),
      baseUrl: baseUrl,
      anonKey: anonKey,
    );

    final session = await api.refresh(
      'refresh-1',
      fallbackEmail: 'pablo@example.com',
    );

    expect(session.accessToken, 'access-2');
    expect(session.email, 'pablo@example.com');
  });

  test('throws notConfigured without project settings', () async {
    final api = AuthApi(
      client: MockClient((_) async => http.Response('', 200)),
      baseUrl: '',
      anonKey: '',
    );

    await expectLater(
      api.signIn(email: 'pablo@example.com', password: 'secret123'),
      throwsA(
        isA<AuthException>().having(
          (error) => error.code,
          'code',
          AuthErrorCode.notConfigured,
        ),
      ),
    );
  });
}
