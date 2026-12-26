

import '../../../core/network/api_service.dart';

class AuthRepository {
  final ApiService apiService;

  AuthRepository(this.apiService);

  Future<Map<String, dynamic>> login({
    required String phone,
    required String password,
  }) async {
    final response = await apiService.dio.post(
      '/login',
      data: {
        'phone': phone,
        'password': password,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await apiService.dio.post(
      '/register',
      data: {
        'name': name,
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }

  Future<Map<String, dynamic>> getUser() async {
    final response = await apiService.dio.get('/user');
    return Map<String, dynamic>.from(response.data);
  }

  Future<void> logout() async {
    await apiService.dio.post('/logout');
  }
}
