import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';
import '../models/schedule/daily_schedule_model.dart';

import 'AuthService.dart';

class ScheduleService {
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
  // Class Schedule
  // GET /schedule/student/{studentId}
  //==========================================================

  Future<List<SessionModel>> getSchedule() async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.schedule}/student/$studentId",
      );

      return (response.data as List)
          .map((e) => SessionModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print("========== SCHEDULE ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("====================================");

      rethrow;
    }
  }

  //==========================================================
  // Month Exams
  // GET /schedule/student/{studentId}/exams/month
  //==========================================================

  Future<List<SessionModel>> getMonthExams() async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.schedule}/student/$studentId/exams/month",
      );

      return (response.data as List)
          .map((e) => SessionModel.fromJson(e))
          .toList();
    } on DioException {
      rethrow;
    }
  }

  //==========================================================
  // Final Exams
  // GET /schedule/student/{studentId}/exams/final
  //==========================================================

  Future<List<SessionModel>> getFinalExams() async {
    try {
      await _ensureLogin();

      final studentId = await _getStudentId();

      final response = await _apiClient.dio.get(
        "${EndPoints.schedule}/student/$studentId/exams/final",
      );

      return (response.data as List)
          .map((e) => SessionModel.fromJson(e))
          .toList();
    } on DioException {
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