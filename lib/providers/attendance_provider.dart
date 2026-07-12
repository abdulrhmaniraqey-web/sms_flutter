import 'package:flutter/material.dart';

import '../models/attendance/attendance_overview_model.dart';
import '../services/attendance_service.dart';

class AttendanceProvider extends ChangeNotifier {
  final AttendanceService _attendanceService = AttendanceService();

  AttendanceOverview? attendance;

  bool isLoading = false;

  String? errorMessage;

  Future<void> loadAttendance() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      attendance = await _attendanceService.getOverview();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshOverview() async {
    await loadAttendance();
  }

  void clear() {
    attendance = null;
    errorMessage = null;
    isLoading = false;
    notifyListeners();
  }
}