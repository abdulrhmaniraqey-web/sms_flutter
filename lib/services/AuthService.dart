import 'dart:convert';

import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await _apiClient.dio.post(
        EndPoints.login,
        data: {
          "email": email,
          "password": password,
        },
      );

      // Handle response if it comes as String or Map
      final Map<String, dynamic> data = response.data is String
          ? jsonDecode(response.data)
          : Map<String, dynamic>.from(response.data);

      final String token = data["token"];
      final int studentId = data["studentId"];

      // Save token
      await SecureStorage.saveToken(token);

      // Save student id
      await SecureStorage.saveStudentId(studentId);

      print("=================================");
      print("LOGIN SUCCESS");
      print("TOKEN = $token");
      print("ROLE = ${data["role"]}");
      print("STUDENT ID = $studentId");
      print("=================================");

      return data;

    } on DioException catch (e) {

      print("=================================");
      print("LOGIN FAILED");
      print("STATUS = ${e.response?.statusCode}");
      print("DATA = ${e.response?.data}");
      print("=================================");

      throw Exception("Login failed");

    } catch (e) {

      print("=================================");
      print("LOGIN ERROR");
      print(e);
      print("=================================");

      throw Exception("Something went wrong");
    }
  }
}