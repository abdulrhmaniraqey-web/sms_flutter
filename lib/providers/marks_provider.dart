import 'package:flutter/material.dart';

import '../models/Marks/mark_model.dart';
import '../services/marks_service.dart';

class MarksProvider extends ChangeNotifier {
  final MarksService _service = MarksService();

  List<MarkModel> marks = [];

  bool isLoading = false;

  String? error;

  Future<void> loadMarks() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      marks = await _service.getMarks();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMarksByCourse(int courseId) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      marks = await _service.getMarksByCourse(courseId);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadMarks();
  }

  void clear() {
    marks.clear();
    error = null;
    notifyListeners();
  }
}