import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/constants.dart';

class ApiService {
  final Dio _dio = Dio();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  ApiService() {
    _dio.options.baseUrl = AppConstants.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);

    // Add interceptor to include token in headers
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: AppConstants.tokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // Handle global errors if needed (e.g. token expiration)
          return handler.next(e);
        },
      ),
    );
  }

  // Auth: Login
  Future<Response> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Auth: Register
  Future<Response> register(String email, String password) async {
    try {
      final response = await _dio.post(
        '/register',
        data: {'email': email, 'password': password},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Notes: Get All (Using reqres 'users' as placeholder for notes list)
  Future<Response> getNotes() async {
    try {
      // For demo with reqres.in, we use /users to get a list
      return await _dio.get('/users');
    } catch (e) {
      rethrow;
    }
  }

  // Notes: Create (Using reqres 'users' as placeholder for note creation)
  Future<Response> createNote(String title, String content) async {
    try {
      return await _dio.post('/users', data: {'name': title, 'job': content});
    } catch (e) {
      rethrow;
    }
  }

  // Notes: Update
  Future<Response> updateNote(String id, String title, String content) async {
    try {
      return await _dio.put(
        '/users/$id',
        data: {'name': title, 'job': content},
      );
    } catch (e) {
      rethrow;
    }
  }

  // Notes: Delete
  Future<Response> deleteNote(String id) async {
    try {
      return await _dio.delete('/users/$id');
    } catch (e) {
      rethrow;
    }
  }
}
