import 'dart:convert';

import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';
import '../models/attendance/attendance_daily_model.dart';
import '../models/attendance/attendance_monthly_model.dart';
import '../models/attendance/attendance_overview_model.dart';
import 'AuthService.dart';

class AttendanceService {
  final ApiClient _apiClient = ApiClient();

  // ==========================================================
  // Helpers
  // ==========================================================

  Future<void> _ensureLogin() async {
    final token = await SecureStorage.getToken();

    if (token == null || token.isEmpty) {
      await AuthService().login(
        email: "fatma@school.edu",
        password: "123456",
      );
    }
  }

  Future<int> _getStudentId() async {
    final studentId = await SecureStorage.getStudentId();

    if (studentId == null) {
      throw Exception("Student ID not found");
    }

    return studentId;
  }


  Future<Response> _get(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
      }) async {

    await _ensureLogin();

    final studentId = await _getStudentId();

    final query = <String, dynamic>{
      "studentId": studentId,
      ...?queryParameters,
    };

    return await _apiClient.dio.get(
      endpoint,
      queryParameters: query,
    );
  }


  // Convert String JSON to Map
  Map<String, dynamic> _parseResponse(dynamic data) {

    if (data is String) {
      return Map<String, dynamic>.from(
        jsonDecode(data),
      );
    }

    return Map<String, dynamic>.from(data);
  }


  // ==========================================================
  // Overview
  // ==========================================================

  Future<AttendanceOverview> getOverview() async {

    try {

      final response = await _get(
        EndPoints.attendanceOverview,
      );

      final data = _parseResponse(response.data);

      return AttendanceOverview.fromJson(data);


    } catch (e, stackTrace) {

      print("========== OVERVIEW EXCEPTION ==========");
      print(e);
      print(stackTrace);
      print("========================================");

      rethrow;
    }
  }



  // ==========================================================
  // Daily
  // ==========================================================

  // Future<AttendanceDaily> getDailyAttendance({
  //   required String date,
  // }) async {
  //
  //   final response = await _get(
  //     EndPoints.attendanceDaily,
  //     queryParameters: {
  //       "date": date,
  //     },
  //   );
  //
  //   final data = _parseResponse(response.data);
  //
  //   return AttendanceDaily.fromJson(data);
  // }



  // ==========================================================
  // Monthly
  // ==========================================================

  Future<AttendanceMonthly> getMonthlyAttendance({
    required int month,
    required int year,
  }) async {

    final response = await _get(
      EndPoints.attendanceMonthly,
      queryParameters: {
        "month": month,
        "year": year,
      },
    );

    final data = _parseResponse(response.data);

    return AttendanceMonthly.fromJson(data);
  }
}