import 'dart:async';

import 'package:proposits/core/config/supabase_config.dart';
import 'package:proposits/core/network/http_client_provider.dart';
import 'package:proposits/features/auth/data/auth_api.dart';
import 'package:proposits/features/auth/data/session_store.dart';
import 'package:proposits/features/auth/domain/auth_session.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  late final AuthApi _api;
  late final SessionStore _store;
  Future<String?>? _refreshInFlight;

  @override
  Future<AuthSession?> build() async {
    _api = AuthApi(
      client: ref.watch(httpClientProvider),
      baseUrl: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
    );
    _store = SessionStore();
    if (!SupabaseConfig.isConfigured) return null;
    final stored = await _store.read();
    if (stored == null) return null;
    if (!stored.isExpired) return stored;
    try {
      final refreshed = await _api.refresh(
        stored.refreshToken,
        fallbackEmail: stored.email,
      );
      await _store.save(refreshed);
      return refreshed;
    } on AuthException {
      await _store.clear();
      return null;
    }
  }

  Future<void> signIn(String email, String password) async {
    final session = await _api.signIn(email: email, password: password);
    await _store.save(session);
    state = AsyncData(session);
  }

  /// Returns whether the account still needs email confirmation.
  Future<bool> signUp(String email, String password) async {
    final result = await _api.signUp(email: email, password: password);
    final session = result.session;
    if (session == null) return true;
    await _store.save(session);
    state = AsyncData(session);
    return false;
  }

  Future<void> signOut() async {
    final current = state.value;
    await _store.clear();
    state = const AsyncData(null);
    if (current != null) {
      unawaited(_api.signOut(current.accessToken));
    }
  }

  Future<String?> accessToken({bool forceRefresh = false}) async {
    var current = state.value;
    if (current == null && state.isLoading) {
      current = await future;
    }
    if (current == null) return null;
    if (!forceRefresh && !current.isExpired) return current.accessToken;
    final pending = _refreshInFlight;
    if (pending != null) return await pending;
    final refresh = _refresh(current);
    _refreshInFlight = refresh;
    try {
      return await refresh;
    } finally {
      if (identical(_refreshInFlight, refresh)) _refreshInFlight = null;
    }
  }

  Future<String?> _refresh(AuthSession session) async {
    try {
      final refreshed = await _api.refresh(
        session.refreshToken,
        fallbackEmail: session.email,
      );
      await _store.save(refreshed);
      if (state.value != null) state = AsyncData(refreshed);
      return refreshed.accessToken;
    } on AuthException {
      await _store.clear();
      state = const AsyncData(null);
      return null;
    }
  }
}
