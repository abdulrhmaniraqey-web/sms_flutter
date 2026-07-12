import 'package:flutter/material.dart';

import '../models/attendance/attendance_monthly_model.dart';
import '../services/attendance_service.dart';

class AttendanceMonthlyProvider extends ChangeNotifier {
  final AttendanceService _attendanceService = AttendanceService();

  AttendanceMonthly? monthlyAttendance;

  bool isLoading = false;
  String? errorMessage;

  Future<void> loadMonthly({
    int? month,
    int? year,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final now = DateTime.now();

      monthlyAttendance = await _attendanceService.getMonthlyAttendance(
        month: month ?? now.month,
        year: year ?? now.year,
      );
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    if (monthlyAttendance == null) {
      await loadMonthly();
      return;
    }

    await loadMonthly(
      month: monthlyAttendance!.month,
      year: monthlyAttendance!.year,
    );
  }

  Future<void> changeMonth({
    required int month,
    required int year,
  }) async {
    await loadMonthly(
      month: month,
      year: year,
    );
  }

  void clear() {
    monthlyAttendance = null;
    errorMessage = null;
    isLoading = false;
    notifyListeners();
  }
}