import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/core/errors/api_error_handler.dart';
import 'package:library_project/core/errors/app_exception.dart';

void main() {
  const handler = ApiErrorHandler();

  test('converts a connection timeout into a timeout exception', () {
    final dioError = DioException(
      requestOptions: RequestOptions(path: '/test'),
      type: DioExceptionType.connectionTimeout,
    );

    final result = handler.handle(dioError);

    expect(result.type, AppExceptionType.timeout);
    expect(result.message, 'The connection timed out. Please try again.');
  });

  test('converts a server error into a safe server exception', () {
    final dioError = DioException(
      requestOptions: RequestOptions(path: '/test'),
      response: Response<dynamic>(
        requestOptions: RequestOptions(path: '/test'),
        statusCode: 500,
      ),
      type: DioExceptionType.badResponse,
    );

    final result = handler.handle(dioError);

    expect(result.type, AppExceptionType.server);
    expect(result.statusCode, 500);
    expect(
      result.message,
      'The server encountered a problem. Please try again later.',
    );
  });

  test('converts an unsuccessful HTTP response into a request exception', () {
    final dioError = DioException(
      requestOptions: RequestOptions(path: '/test'),
      response: Response<dynamic>(
        requestOptions: RequestOptions(path: '/test'),
        statusCode: 422,
      ),
      type: DioExceptionType.badResponse,
    );

    final result = handler.handle(dioError);

    expect(result.type, AppExceptionType.request);
    expect(result.statusCode, 422);
    expect(result.message, 'The submitted information is invalid.');
  });

  test('converts an unexpected error into a safe exception', () {
    final result = handler.handle(StateError('technical internal detail'));

    expect(result.type, AppExceptionType.unexpected);
    expect(result.message, 'An unexpected error occurred. Please try again.');
  });

  test('converts a connection error into a network exception', () {
    final dioError = DioException(
      requestOptions: RequestOptions(path: '/test'),
      type: DioExceptionType.connectionError,
    );

    final result = handler.handle(dioError);

    expect(result.type, AppExceptionType.network);
    expect(
      result.message,
      'Unable to connect to the server. Check your internet connection.',
    );
  });
}
