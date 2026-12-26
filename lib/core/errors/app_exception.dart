/// A safe, user-facing error used throughout the application.
///
/// Technical details should not be stored in [message] because this exception
/// is intended to be shown in the UI.
class AppException implements Exception {
  const AppException({
    required this.message,
    required this.type,
    this.statusCode,
  });

  final String message;
  final AppExceptionType type;
  final int? statusCode;

  @override
  String toString() => message;
}

enum AppExceptionType { network, timeout, server, request, unexpected }
