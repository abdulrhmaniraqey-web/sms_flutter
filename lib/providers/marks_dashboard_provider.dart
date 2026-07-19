import 'package:flutter/material.dart';

import '../models/Marks/student_marks_dashboard_model.dart';
import '../services/marks_service.dart';

class MarksDashboardProvider extends ChangeNotifier {
  final MarksService _service = MarksService();

  StudentMarksDashboardModel? dashboard;

  bool isLoading = false;

  String? error;

  Future<void> loadDashboard() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      dashboard = await _service.getDashboard();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadDashboard();
  }

  void clear() {
    dashboard = null;
    error = null;
    notifyListeners();
  }
}