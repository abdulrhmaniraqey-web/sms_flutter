class SubjectMarkModel {
  final String subject;
  final double percentage;

  const SubjectMarkModel({
    required this.subject,
    required this.percentage,
  });

  factory SubjectMarkModel.fromJson(Map<String, dynamic> json) {
    return SubjectMarkModel(
      subject: json["subject"] ?? "",
      percentage: (json["percentage"] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "subject": subject,
      "percentage": percentage,
    };
  }
}