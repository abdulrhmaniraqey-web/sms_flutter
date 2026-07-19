// import 'package:flutter/material.dart';
//
// import '../models/attendance/attendance_daily_model.dart';
// import '../services/attendance_service.dart';
//
// class AttendanceDailyProvider extends ChangeNotifier {
//   final AttendanceService _attendanceService = AttendanceService();
//
//   AttendanceDaily? dailyAttendance;
//
//   bool isLoading = false;
//   String? errorMessage;
//
//   // ================= Loading =================
//
//   void _startLoading() {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();
//   }
//
//   void _stopLoading() {
//     isLoading = false;
//     notifyListeners();
//   }
//
//   void _setError(dynamic error) {
//     errorMessage = error.toString();
//     isLoading = false;
//     notifyListeners();
//   }
//
//   // ================= Load Daily =================
//
//   Future<void> loadDailyAttendance({
//     DateTime? date,
//   }) async {
//     try {
//       _startLoading();
//
//       final selectedDate = date ?? DateTime.now();
//
//       dailyAttendance = await _attendanceService.getDailyAttendance(
//         date: selectedDate.toIso8601String().split('T').first,
//       );
//
//       _stopLoading();
//     } catch (e) {
//       _setError(e);
//     }
//   }
//
//   // ================= Refresh =================
//
//   Future<void> refresh({
//     DateTime? date,
//   }) async {
//     await loadDailyAttendance(date: date);
//   }
//
//   // ================= Clear =================
//
//   void clear() {
//     dailyAttendance = null;
//     errorMessage = null;
//     isLoading = false;
//     notifyListeners();
//   }
// }