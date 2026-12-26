import 'package:dio/dio.dart';

import 'app_exception.dart';

/// Converts Dio and unexpected errors into consistent application errors.
class ApiErrorHandler {
  const ApiErrorHandler();

  AppException handle(Object error) {
    if (error is DioException) {
      return _handleDioError(error);
    }

    // Do not expose exception text or internal stack details to the UI.
    return const AppException(
      message: 'An unexpected error occurred. Please try again.',
      type: AppExceptionType.unexpected,
    );
  }

  AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const AppException(
          message: 'The connection timed out. Please try again.',
          type: AppExceptionType.timeout,
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return const AppException(
          message:
              'Unable to connect to the server. Check your internet connection.',
          type: AppExceptionType.network,
        );
      case DioExceptionType.cancel:
        return const AppException(
          message: 'The request was cancelled.',
          type: AppExceptionType.request,
        );
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.unknown:
        return const AppException(
          message: 'Unable to complete the request. Please try again.',
          type: AppExceptionType.network,
        );
    }
  }

  AppException _handleBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;

    if (statusCode != null && statusCode >= 500) {
      return AppException(
        message: 'The server encountered a problem. Please try again later.',
        type: AppExceptionType.server,
        statusCode: statusCode,
      );
    }

    if (statusCode == 401) {
      return const AppException(
        message: 'Authentication is required.',
        type: AppExceptionType.request,
        statusCode: 401,
      );
    }

    if (statusCode == 403) {
      return const AppException(
        message: 'You do not have permission to complete this request.',
        type: AppExceptionType.request,
        statusCode: 403,
      );
    }

    if (statusCode == 404) {
      return const AppException(
        message: 'The requested resource was not found.',
        type: AppExceptionType.request,
        statusCode: 404,
      );
    }

    if (statusCode == 422) {
      return const AppException(
        message: 'The submitted information is invalid.',
        type: AppExceptionType.request,
        statusCode: 422,
      );
    }

    if (statusCode != null && statusCode >= 400) {
      return AppException(
        message: 'The request could not be completed.',
        type: AppExceptionType.request,
        statusCode: statusCode,
      );
    }

    return const AppException(
      message: 'The server returned an unsuccessful response.',
      type: AppExceptionType.request,
    );
  }
}
