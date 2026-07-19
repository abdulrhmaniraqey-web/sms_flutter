import 'package:flutter/material.dart';

import '../models/dashboard/dashboard_model.dart';
import '../services/dashboard_service.dart';

class DashboardProvider extends ChangeNotifier {
  final DashboardService _service = DashboardService();

  DashboardModel? _dashboard;
  bool _isLoading = false;
  String? _errorMessage;

  //==========================================================
  // Getters
  //==========================================================

  DashboardModel? get dashboard => _dashboard;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  //==========================================================
  // Load Dashboard
  //==========================================================

  Future<void> loadDashboard() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _dashboard = await _service.getDashboard();
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  //==========================================================
  // Refresh
  //==========================================================

  Future<void> refresh() async {
    await loadDashboard();
  }

  //==========================================================
  // Clear Error
  //==========================================================

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}