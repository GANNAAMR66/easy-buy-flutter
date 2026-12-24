class AuthTokensModel {
  final String accessToken;
  final String refreshToken;
  final String expiresAtUtc;

  AuthTokensModel({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAtUtc,
  });

  factory AuthTokensModel.fromJson(dynamic raw) {
    final json = raw as Map;
    return AuthTokensModel(
      accessToken: (json['accessToken'] ?? '').toString(),
      refreshToken: (json['refreshToken'] ?? '').toString(),
      expiresAtUtc: (json['expiresAtUtc'] ?? '').toString(),
    );
  }
}