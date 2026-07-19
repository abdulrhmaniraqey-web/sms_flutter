class MarkModel {
  final int id;
  final int courseId;
  final String courseName;

  final int studentId;
  final String studentName;

  final int typeId;
  final String typeName;

  final String feedbackDate;

  final String? feedback;
  final String? notes;

  final bool isApproved;

  final int score;
  final int maxScore;

  const MarkModel({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.studentId,
    required this.studentName,
    required this.typeId,
    required this.typeName,
    required this.feedbackDate,
    this.feedback,
    this.notes,
    required this.isApproved,
    required this.score,
    required this.maxScore,
  });

  factory MarkModel.fromJson(Map<String, dynamic> json) {
    return MarkModel(
      id: json["id"] ?? 0,
      courseId: json["courseId"] ?? 0,
      courseName: json["courseName"] ?? "",
      studentId: json["studentId"] ?? 0,
      studentName: json["studentName"] ?? "",
      typeId: json["typeId"] ?? 0,
      typeName: json["typeName"] ?? "",
      feedbackDate: json["feedbackDate"] ?? "",
      feedback: json["feedback"],
      notes: json["notes"],
      isApproved: json["isApproved"] ?? false,
      score: json["score"] ?? 0,
      maxScore: json["maxScore"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "courseId": courseId,
      "courseName": courseName,
      "studentId": studentId,
      "studentName": studentName,
      "typeId": typeId,
      "typeName": typeName,
      "feedbackDate": feedbackDate,
      "feedback": feedback,
      "notes": notes,
      "isApproved": isApproved,
      "score": score,
      "maxScore": maxScore,
    };
  }
}