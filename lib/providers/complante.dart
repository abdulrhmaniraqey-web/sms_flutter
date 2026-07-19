import 'package:flutter/material.dart';
import 'package:attend_flutter/models/complante/complaint_details_model.dart';

import '../models/complante/complaint_statistics_model.dart';
import '../models/complante/complante.dart';
import '../services/complaints_service.dart';

class ComplaintsProvider extends ChangeNotifier {
  final ComplaintsService _complaintsService = ComplaintsService();

  List<ComplaintModel> complaints = [];

  ComplaintStatisticsModel? statistics;

  ComplaintDetailsModel? selectedComplaint;

  int? selectedComplaintId;

  bool isLoading = false;

  bool isSubmitting = false;

  String? errorMessage;

  //==========================================================
  // Load All Complaints
  //==========================================================

  Future<void> loadComplaints() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      complaints = await _complaintsService.getMyComplaints();

      statistics = await _complaintsService.getStatistics();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //==========================================================
  // Refresh
  //==========================================================

  Future<void> refresh() async {
    await loadComplaints();
  }

  //==========================================================
  // Load Complaint Details
  //==========================================================

  Future<void> loadComplaintDetails(int complaintId) async {
    try {
      selectedComplaintId = complaintId;

      selectedComplaint =
      await _complaintsService.getComplaintDetails(complaintId);

      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  //==========================================================
  // Create Complaint
  //==========================================================

  Future<void> createComplaint({
    required String title,
    required String description,
  }) async {
    try {
      isSubmitting = true;
      notifyListeners();

      await _complaintsService.createComplaint(
        title: title,
        description: description,
      );

      await loadComplaints();
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  //==========================================================
  // Clear Selected Complaint
  //==========================================================

  void clearSelection() {
    selectedComplaint = null;
    selectedComplaintId = null;
    notifyListeners();
  }

  //==========================================================
  // Clear Provider
  //==========================================================

  void clear() {
    complaints.clear();
    statistics = null;
    selectedComplaint = null;
    selectedComplaintId = null;
    errorMessage = null;
    isLoading = false;
    isSubmitting = false;
    notifyListeners();
  }
}