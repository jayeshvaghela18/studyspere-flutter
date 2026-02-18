import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import 'api_service.dart';
import '../utils/constants.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<User> login(String email, String password) async {
    try {
      final Response response = await _apiService.login(email, password);
      if (response.statusCode == 200) {
        final token = response.data['token'];
        await _storage.write(key: AppConstants.tokenKey, value: token);
        return User(email: email, token: token);
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  Future<User> register(String email, String password) async {
    try {
      final Response response = await _apiService.register(email, password);
      if (response.statusCode == 200) {
        final token =
            response.data['token']; // Adjust based on actual API response
        await _storage.write(key: AppConstants.tokenKey, value: token);
        return User(email: email, token: token); // Adjust ID if returned
      } else {
        throw Exception('Failed to register');
      }
    } catch (e) {
      throw Exception('Registration error: $e');
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: AppConstants.tokenKey);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.tokenKey);
  }
}
