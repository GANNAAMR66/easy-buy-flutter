import 'dart:io';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'token_storage.dart';

class DioClient {
  final Dio dio;
  final TokenStorage _tokenStorage;

  DioClient(this._tokenStorage)
      : dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  ) {
    if (kDebugMode) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, host, port) => kDebugMode && host == 'accessories-eshop.runasp.net';
        return client;
      };
    }
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStorage.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final request = error.requestOptions;
          final isAuthCall = request.path.contains('/api/auth/login') ||
              request.path.contains('/api/auth/refresh-token');

          if (error.response?.statusCode == 401 &&
              !isAuthCall &&
              request.extra['retried'] != true) {
            final refreshToken = await _tokenStorage.getRefreshToken();
            if (refreshToken != null && refreshToken.isNotEmpty) {
              try {
                final refreshDio = Dio(
                  BaseOptions(
                    baseUrl: ApiEndpoints.baseUrl,
                    headers: {'Content-Type': 'application/json'},
                  ),
                );
      _configureRunaspDebugCert(refreshDio);
                final response = await refreshDio.post(
                  ApiEndpoints.refreshToken,
                  data: {
                    'refreshToken': refreshToken,
                    'useCookies': false,
                  },
                );

                final data = response.data as Map<String, dynamic>;
                final newAccess = (data['accessToken'] ?? '') as String;
                final newRefresh = (data['refreshToken'] ?? refreshToken) as String;

                if (newAccess.isNotEmpty) {
                  await _tokenStorage.saveTokens(
                    accessToken: newAccess,
                    refreshToken: newRefresh,
                  );
                  request.extra['retried'] = true;
                  request.headers['Authorization'] = 'Bearer $newAccess';
                  final retried = await dio.fetch(request);
                  return handler.resolve(retried);
                }
              } catch (_) {
                await _tokenStorage.clearTokens();
              }
            }
          }
          handler.next(error);
        },
      ),
    );
  }
}

void _configureRunaspDebugCert(Dio client) {
  if (!kDebugMode) return;
  client.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final httpClient = HttpClient();
      httpClient.badCertificateCallback = (cert, host, port) =>
          kDebugMode && host == 'accessories-eshop.runasp.net';
      return httpClient;
    },
  );
}

