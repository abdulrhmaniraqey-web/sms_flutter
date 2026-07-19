import 'monthly_marks_model.dart';
import 'subject_average_model.dart';

class StudentMarksDashboardModel {
  final double averagePercentage;
  final double highestMark;
  final double lowestMark;

  final int totalSubjects;
  final int academicRank;

  final List<MonthlyMarksModel> monthlyMarks;
  final List<SubjectAverageModel> subjectAverages;

  const StudentMarksDashboardModel({
    required this.averagePercentage,
    required this.highestMark,
    required this.lowestMark,
    required this.totalSubjects,
    required this.academicRank,
    required this.monthlyMarks,
    required this.subjectAverages,
  });

  factory StudentMarksDashboardModel.fromJson(
      Map<String, dynamic> json) {
    return StudentMarksDashboardModel(
      averagePercentage:
      (json["averagePercentage"] as num?)?.toDouble() ?? 0,

      highestMark:
      (json["highestMark"] as num?)?.toDouble() ?? 0,

      lowestMark:
      (json["lowestMark"] as num?)?.toDouble() ?? 0,

      totalSubjects: json["totalSubjects"] ?? 0,

      academicRank: json["academicRank"] ?? 0,

      monthlyMarks: (json["monthlyMarks"] as List<dynamic>? ?? [])
          .map((e) => MonthlyMarksModel.fromJson(e))
          .toList(),

      subjectAverages:
      (json["subjectAverages"] as List<dynamic>? ?? [])
          .map((e) => SubjectAverageModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "averagePercentage": averagePercentage,
      "highestMark": highestMark,
      "lowestMark": lowestMark,
      "totalSubjects": totalSubjects,
      "academicRank": academicRank,
      "monthlyMarks":
      monthlyMarks.map((e) => e.toJson()).toList(),
      "subjectAverages":
      subjectAverages.map((e) => e.toJson()).toList(),
    };
  }
}