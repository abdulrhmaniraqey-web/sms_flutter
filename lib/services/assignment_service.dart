import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';

import '../core/storage/secure_storage.dart';
import '../models/assiment/assignment_model.dart';
import 'AuthService.dart';

class AssignmentService {
  final ApiClient _apiClient = ApiClient();

  //==========================================================
  // Ensure Login
  //==========================================================

  Future<void> _ensureLogin() async {
    final token = await SecureStorage.getToken();

    if (token == null || token.isEmpty) {
      await AuthService().login(
        email: "fatma@school.edu",
        password: "123456",
      );
    }
  }

  //==========================================================
  // Get All Assignments
  // GET /assignments
  //==========================================================

  Future<List<AssignmentModel>> getAssignments() async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        EndPoints.assignments,
      );

      return (response.data as List)
          .map((e) => AssignmentModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print("========== ASSIGNMENTS ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("=======================================");

      rethrow;
    }
  }

  //==========================================================
  // Get Assignment By Id
  // GET /assignments/{id}
  //==========================================================

  Future<AssignmentModel> getAssignmentById(int id) async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        "${EndPoints.assignments}/$id",
      );

      return AssignmentModel.fromJson(response.data);
    } on DioException catch (e) {
      print("====== ASSIGNMENT DETAILS ERROR ======");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("======================================");

      rethrow;
    }
  }

  //==========================================================
  // Get Assignments By Course
  // GET /assignments/course/{courseId}
  //==========================================================

  Future<List<AssignmentModel>> getAssignmentsByCourse(
      int courseId) async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        "${EndPoints.assignments}/course/$courseId",
      );

      return (response.data as List)
          .map((e) => AssignmentModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print("====== ASSIGNMENTS COURSE ERROR ======");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("======================================");

      rethrow;
    }
  }

  //==========================================================
  // Refresh Token
  //==========================================================

  Future<void> refreshTokenIfNeeded() async {
    await _ensureLogin();
  }
}