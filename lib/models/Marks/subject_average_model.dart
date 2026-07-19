class SubjectAverageModel {
  final int? courseId;
  final String subject;
  final double percentage;

  const SubjectAverageModel({
    this.courseId,
    required this.subject,
    required this.percentage,
  });

  factory SubjectAverageModel.fromJson(Map<String, dynamic> json) {
    return SubjectAverageModel(
      courseId: json["courseId"],
      subject: json["subject"] ?? "",
      percentage: (json["percentage"] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "courseId": courseId,
      "subject": subject,
      "percentage": percentage,
    };
  }
}