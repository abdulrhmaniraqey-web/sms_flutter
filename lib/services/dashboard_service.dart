import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';
import '../models/dashboard/dashboard_model.dart';
import 'AuthService.dart';

class DashboardService {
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
  // Dashboard
  // GET /dashboard
  //==========================================================

  Future<DashboardModel> getDashboard() async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        EndPoints.dashboard,
      );

      return DashboardModel.fromJson(response.data);
    } on DioException catch (e) {
      print("========== DASHBOARD ERROR ==========");
      print("STATUS : ${e.response?.statusCode}");
      print("DATA   : ${e.response?.data}");
      print("=====================================");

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