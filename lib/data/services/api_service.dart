import 'package:dio/dio.dart';

/// Placeholder HTTP client — swap mock repositories for real endpoints later.
class ApiService {
  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                // TODO: Replace with real backend base URL from env/config.
                baseUrl: 'https://api.hiresense.local/v1',
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 15),
                headers: {'Content-Type': 'application/json'},
              ),
            );

  final Dio _dio;

  Dio get client => _dio;

  // TODO: Wire interceptors for auth tokens once authentication is implemented.
  void setAuthToken(String? token) {
    if (token == null) {
      _dio.options.headers.remove('Authorization');
    } else {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  // TODO: Implement real GET/POST helpers used by repositories.
  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? query}) {
    return _dio.get<T>(path, queryParameters: query);
  }

  Future<Response<T>> post<T>(String path, {Object? data}) {
    return _dio.post<T>(path, data: data);
  }
}
