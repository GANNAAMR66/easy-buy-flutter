import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'auth_tokens_model.dart';
import 'token_storage.dart';

class AuthRemoteDataSource {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthRemoteDataSource(this._dio, this._tokenStorage);

  Future login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: {
        'email': email.trim(),
        'password': password,
      },
    );
    final tokens = AuthTokensModel.fromJson(response.data);
    await _tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );
    return tokens;
  }

  Future register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final parts = fullName.trim().split(' ');
    final firstName = parts.first;
    final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : firstName;

    await _dio.post(
      ApiEndpoints.register,
      data: {
        'email': email.trim(),
        'firstName': firstName,
        'lastName': lastName,
        'password': password,
      },
    );
  }

  Future verifyEmail({required String email, required String otp}) async {
    await _dio.post(
      ApiEndpoints.verifyEmail,
      data: {'email': email.trim(), 'otp': otp.trim()},
    );
  }

  Future forgotPassword({required String email}) async {
    await _dio.post(
      ApiEndpoints.forgotPassword,
      data: {'email': email.trim()},
    );
  }

  Future getMe() async {
    final response = await _dio.get(ApiEndpoints.me);
    return response.data;
  }

  Future logout() async {
    try {
      await _dio.post(ApiEndpoints.logout);
    } finally {
      await _tokenStorage.clearTokens();
    }
  }
}