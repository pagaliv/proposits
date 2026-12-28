import 'package:meta/meta.dart';

@immutable
class AuthSession {
  const new({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
    required this.email,
  });

  factory fromJson(Map<String, Object?> json) => AuthSession(
    accessToken: json['accessToken']! as String,
    refreshToken: json['refreshToken']! as String,
    expiresAt: DateTime.parse(json['expiresAt']! as String),
    email: json['email'] as String? ?? '',
  );

  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;
  final String email;

  bool get isExpired =>
      !DateTime.now().isBefore(expiresAt.subtract(const Duration(seconds: 30)));

  Map<String, Object?> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresAt': expiresAt.toIso8601String(),
    'email': email,
  };
}
