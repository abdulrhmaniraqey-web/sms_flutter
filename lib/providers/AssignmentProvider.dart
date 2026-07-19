import 'package:flutter/material.dart';


import '../models/assiment/assignment_model.dart';
import '../services/assignment_service.dart';

class AssignmentProvider extends ChangeNotifier {
  final AssignmentService _service = AssignmentService();

  //==========================================================
  // State
  //==========================================================

  bool _isLoading = false;
  String? _errorMessage;
  List<AssignmentModel> _assignments = [];

  //==========================================================
  // Getters
  //==========================================================

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<AssignmentModel> get assignments => _assignments;

  //==========================================================
  // Load Assignments
  //==========================================================

  Future<void> loadAssignments() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _assignments = await _service.getAssignments();
    } catch (e) {
      _errorMessage = "Failed to load assignments";
    }

    _isLoading = false;
    notifyListeners();
  }

  //==========================================================
  // Refresh
  //==========================================================

  Future<void> refresh() async {
    await loadAssignments();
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

  int get completedAssignments =>
      _assignments.isEmpty ? 0 : _assignments.first.completed;

  int get totalAssignments =>
      _assignments.isEmpty ? 0 : _assignments.first.total;

  int get completionPercent =>
      _assignments.isEmpty ? 0 : _assignments.first.completionPercent;

  int get remainingAssignments =>
      totalAssignments - completedAssignments;
}