
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';

import '../../../core/network/api_service.dart';
import '../../../core/storage/token_storage.dart';
import '../data/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService;
  final TokenStorage _tokenStorage;
  late final AuthRepository _authRepository;

  AuthProvider({
    ApiService? apiService,
    TokenStorage? tokenStorage,
    AuthRepository? authRepository,
  })  : _apiService = apiService ?? ApiService(),
        _tokenStorage = tokenStorage ?? TokenStorage() {
    _authRepository = authRepository ?? AuthRepository(_apiService);
  }

  bool isCheckingAuth = true;
  bool isLoading = false;
  bool isAuthenticated = false;

  Map<String, dynamic>? user;
  String? errorMessage;

  Future<void> initialize() async {
    try {
      final token = await _tokenStorage.getToken();

      if (token == null || token.isEmpty) {
        isAuthenticated = false;
        return;
      }

      _apiService.setToken(token);

      user = await _authRepository.getUser();
      isAuthenticated = true;
    } catch (_) {
      await _tokenStorage.deleteToken();
      _apiService.clearToken();
      user = null;
      isAuthenticated = false;
    } finally {
      isCheckingAuth = false;
      notifyListeners();
    }
  }

  Future<bool> login({
    required String phone,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _authRepository.login(
        phone: phone,
        password: password,
      );

      await _saveSession(response);
      return true;
    } catch (error) {
      errorMessage = _extractError(error);
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _authRepository.register(
        name: name,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      await _saveSession(response);
      return true;
    } catch (error) {
      errorMessage = _extractError(error);
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveSession(Map<String, dynamic> response) async {
    final token = response['token']?.toString();

    if (token == null || token.isEmpty) {
      throw Exception('The server did not return an authentication token.');
    }

    final userData = response['user'];

    if (userData is! Map) {
      throw Exception('The server returned invalid user data.');
    }

    await _tokenStorage.saveToken(token);
    _apiService.setToken(token);

    user = Map<String, dynamic>.from(userData);
    isAuthenticated = true;
  }

  Future<void> loadUser() async {
    try {
      user = await _authRepository.getUser();
      notifyListeners();
    } catch (error) {
      errorMessage = _extractError(error);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    isLoading = true;
    notifyListeners();

    try {
      await _authRepository.logout();
    } catch (_) {
      // يتم إنهاء الجلسة محلياً حتى لو تعذر الاتصال بالخادم.
    } finally {
      await _tokenStorage.deleteToken();
      _apiService.clearToken();

      user = null;
      isAuthenticated = false;
      isLoading = false;
      errorMessage = null;

      notifyListeners();
    }
  }

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }

  String _extractError(Object error) {
    if (error is DioException) {
      final data = error.response?.data;

      if (data is Map) {
        final message = data['message'];

        if (message != null) {
          return message.toString();
        }

        final errors = data['errors'];

        if (errors is Map && errors.isNotEmpty) {
          final firstError = errors.values.first;

          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }

          return firstError.toString();
        }
      }

      if (error.response == null) {
        return 'Unable to connect to the server.';
      }
    }

    return error.toString().replaceFirst('Exception: ', '');
  }
}
