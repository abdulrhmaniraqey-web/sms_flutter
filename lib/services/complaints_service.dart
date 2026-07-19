import 'package:attend_flutter/models/complante/complaint_statistics_model.dart';
import 'package:dio/dio.dart';

import '../core/api/api_clint.dart';
import '../core/api/end_point.dart';
import '../core/storage/secure_storage.dart';
import '../models/complante/complaint_details_model.dart';
import '../models/complante/complante.dart';
import 'AuthService.dart';

class ComplaintsService {
  final ApiClient _apiClient = ApiClient();

  Future<void> _ensureLogin() async {
    final token = await SecureStorage.getToken();

    if (token == null || token.isEmpty) {
      await AuthService().login(
        email: "fatma@school.edu",
        password: "123456",
      );
    }
  }

  Future<void> createComplaint({
    required String title,
    required String description,
  }) async {
    try {
      await _ensureLogin();

      await _apiClient.dio.post(
        EndPoints.complaints,
        data: {
          "title": title,
          "description": description,
        },
      );
    } on DioException catch (e) {
      print(e.response?.data);
      throw Exception("Failed to create complaint");
    }
  }

  Future<List<ComplaintModel>> getMyComplaints() async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        EndPoints.complaints,
      );

      return (response.data as List)
          .map(
            (e) => ComplaintModel.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList();
    } on DioException catch (e) {
      print(e.response?.data);
      throw Exception("Failed to load complaints");
    }
  }

  Future<ComplaintDetailsModel> getComplaintDetails(
      int complaintId) async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        "${EndPoints.complaints}/$complaintId",
      );

      return ComplaintDetailsModel.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    } on DioException catch (e) {
      print(e.response?.data);
      throw Exception("Failed to load complaint details");
    }
  }

  Future<ComplaintStatisticsModel> getStatistics() async {
    try {
      await _ensureLogin();

      final response = await _apiClient.dio.get(
        EndPoints.complaintStatistics,
      );

      return ComplaintStatisticsModel.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    } on DioException catch (e) {
      print(e.response?.data);
      throw Exception("Failed to load statistics");
    }
  }
}