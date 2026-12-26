import '../../../../core/errors/api_error_handler.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/dio_client.dart';

/// Sends book-related requests through Booky's shared Dio client.
///
/// The API contract is not available yet, so callers must provide a confirmed
/// path and this service returns the response without guessing its JSON shape.
class BookService {
  BookService(this._dioClient, {ApiErrorHandler? errorHandler})
    : _errorHandler = errorHandler ?? const ApiErrorHandler();

  final DioClient _dioClient;
  final ApiErrorHandler _errorHandler;

  /// Performs a GET request and returns its unparsed JSON response body.
  ///
  /// Keep the path and query parameter names aligned with the confirmed
  /// Laravel contract before calling this method.
  Future<Object?> get({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dioClient.dio.get<Object?>(
        path,
        queryParameters: queryParameters,
      );
      return response.data;
    } catch (error, stackTrace) {
      final AppException exception = _errorHandler.handle(error);
      Error.throwWithStackTrace(exception, stackTrace);
    }
  }
}
