import 'package:dio/dio.dart';
import 'dio_client.dart';

class AuthService {
  final Dio _dio = DioClient.dio;

  // ---------------- SIGNUP ----------------
  Future<bool> signup(String name, String email, String password) async {
    try {
      final response = await _dio.post(
        "/auth/signup",
        data: {
          "name": name,
          "email": email,
          "password": password,
        },
      );

      print("SIGNUP RESPONSE => ${response.data}");
      return response.statusCode == 200;
    } on DioException catch (e) {
      print("SIGNUP ERROR => ${e.response?.data}");
      return false;
    } catch (e) {
      print("SIGNUP UNKNOWN ERROR => $e");
      return false;
    }
  }

  // ---------------- LOGIN ----------------
  Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final response = await _dio.post(
        "/auth/login",
        data: {
          "email": email,
          "password": password,
        },
      );

      print("LOGIN RESPONSE => ${response.data}");
      return response.data;
    } on DioException catch (e) {
      print("LOGIN ERROR => ${e.response?.data}");
      return null;
    } catch (e) {
      print("LOGIN UNKNOWN ERROR => $e");
      return null;
    }
  }
}
