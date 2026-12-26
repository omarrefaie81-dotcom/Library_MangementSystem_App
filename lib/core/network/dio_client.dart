import 'package:dio/dio.dart';

/// Provides one reusable Dio instance for Booky's API requests.
class DioClient {
  DioClient({
    String baseUrl = '',
    Dio? dio,
    Duration timeout = const Duration(seconds: 30),
  }) : _dio = dio ?? Dio() {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: timeout,
      sendTimeout: timeout,
      receiveTimeout: timeout,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      responseType: ResponseType.json,
    );
  }

  final Dio _dio;

  /// Shared Dio instance used by future services.
  Dio get dio => _dio;

  // Future authentication code can add or remove default headers here.
  // No token storage or authentication behavior is implemented in this task.
  void setDefaultHeader(String name, String value) {
    _dio.options.headers[name] = value;
  }

  void clearDefaultHeader(String name) {
    _dio.options.headers.remove(name);
  }
}
