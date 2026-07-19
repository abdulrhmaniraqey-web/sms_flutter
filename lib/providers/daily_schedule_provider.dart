import 'package:flutter/material.dart';

import '../models/schedule/daily_schedule_model.dart';
import '../services/daily_schedule_service.dart';



class ScheduleProvider extends ChangeNotifier {
  final ScheduleService _service = ScheduleService();

  //==========================================================
  // State
  //==========================================================

  bool _isLoading = false;
  String? _errorMessage;

  List<SessionModel> _schedule = [];
  List<SessionModel> _monthExams = [];
  List<SessionModel> _finalExams = [];

  //==========================================================
  // Getters
  //==========================================================

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<SessionModel> get schedule => _schedule;

  List<SessionModel> get monthExams => _monthExams;

  List<SessionModel> get finalExams => _finalExams;

  //==========================================================
  // Load Class Schedule
  //==========================================================

  Future<void> loadSchedule() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _schedule = await _service.getSchedule();
    } catch (e) {
      _errorMessage = "Failed to load schedule";
    }

    _isLoading = false;
    notifyListeners();
  }

  //==========================================================
  // Load Month Exams
  //==========================================================

  Future<void> loadMonthExams() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _monthExams = await _service.getMonthExams();
    } catch (e) {
      _errorMessage = "Failed to load month exams";
    }

    _isLoading = false;
    notifyListeners();
  }

  //==========================================================
  // Load Final Exams
  //==========================================================

  Future<void> loadFinalExams() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _finalExams = await _service.getFinalExams();
    } catch (e) {
      _errorMessage = "Failed to load final exams";
    }

    _isLoading = false;
    notifyListeners();
  }

  //==========================================================
  // Refresh
  //==========================================================

  Future<void> refresh() async {
    await loadSchedule();
  }

  //==========================================================
  // Clear Error
  //==========================================================

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  //==========================================================
  // Helpers
  //==========================================================

  bool get hasData => _schedule.isNotEmpty;

  int get totalSessions => _schedule.length;
}