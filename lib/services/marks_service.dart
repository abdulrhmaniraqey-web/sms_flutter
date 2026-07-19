import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';
import '../models/Marks/mark_model.dart';
import '../models/Marks/student_marks_dashboard_model.dart';
import 'AuthService.dart';

class MarksService {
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
  // Student Id
  //==========================================================

  Future<int> _getStudentId() async {
    final studentId = await SecureStorage.getStudentId();

    if (studentId == null) {
      throw Exception("Student ID not found");
    }

    return studentId;
  }

  //==========================================================
  // Dashboard
  // GET /marks/student/{studentId}/dashboard
  //==========================================================

  Future<StudentMarksDashboardModel> getDashboard() async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.marks}/student/$studentId/dashboard",
      );

      return StudentMarksDashboardModel.fromJson(response.data);
    } on DioException catch (e) {
      print("========== MARKS DASHBOARD ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("===========================================");

      rethrow;
    }
  }

  //==========================================================
  // All Marks
  // GET /marks/student/{studentId}
  //==========================================================

  Future<List<MarkModel>> getMarks() async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.marks}/student/$studentId",
      );

      return (response.data as List)
          .map((e) => MarkModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print("========== MARKS ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("=================================");

      rethrow;
    }
  }

  //==========================================================
  // Marks By Course
  // GET /marks/student/{studentId}/course/{courseId}
  //==========================================================

  Future<List<MarkModel>> getMarksByCourse(int courseId) async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.marks}/student/$studentId/course/$courseId",
      );

      return (response.data as List)
          .map((e) => MarkModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print("========== MARKS COURSE ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("========================================");

      rethrow;
    }
  }

  //==========================================================
  // Refresh
  //==========================================================

  Future<void> refreshTokenIfNeeded() async {
    await _ensureLogin();
  }
}