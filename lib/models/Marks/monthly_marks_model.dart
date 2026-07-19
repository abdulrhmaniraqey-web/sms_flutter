import 'subject_mark_model.dart';

class MonthlyMarksModel {
  final String month;
  final List<SubjectMarkModel> subjects;

  const MonthlyMarksModel({
    required this.month,
    required this.subjects,
  });

  factory MonthlyMarksModel.fromJson(Map<String, dynamic> json) {
    return MonthlyMarksModel(
      month: json["month"] ?? "",
      subjects: (json["subjects"] as List<dynamic>? ?? [])
          .map((e) => SubjectMarkModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "month": month,
      "subjects": subjects.map((e) => e.toJson()).toList(),
    };
  }
}