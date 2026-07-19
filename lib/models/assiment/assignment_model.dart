class AssignmentModel {
  final int completed;
  final int total;
  final int completionPercent;

  final int id;
  final String name;
  final DateTime deadline;
  final DateTime assignDate;
  final String description;
  final String fileLink;
  final String studentSubmission;
  final List<int> courseIds;

  const AssignmentModel({
    required this.completed,
    required this.total,
    required this.completionPercent,
    required this.id,
    required this.name,
    required this.deadline,
    required this.assignDate,
    required this.description,
    required this.fileLink,
    required this.studentSubmission,
    required this.courseIds,
  });

  factory AssignmentModel.fromJson(Map<String, dynamic> json) {
    return AssignmentModel(
      completed: json["completed"] ?? 0,
      total: json["total"] ?? 0,
      completionPercent: json["completionPercent"] ?? 0,

      id: json["id"] ?? 0,
      name: json["name"] ?? "",

      deadline: DateTime.parse(json["deadline"]),
      assignDate: DateTime.parse(json["assignDate"]),

      description: json["description"] ?? "",
      fileLink: json["fileLink"] ?? "",
      studentSubmission: json["studentSubmission"] ?? "",

      courseIds: (json["courseIds"] as List<dynamic>? ?? [])
          .map((e) => e as int)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "completed": completed,
      "total": total,
      "completionPercent": completionPercent,
      "id": id,
      "name": name,
      "deadline": deadline.toIso8601String(),
      "assignDate": assignDate.toIso8601String(),
      "description": description,
      "fileLink": fileLink,
      "studentSubmission": studentSubmission,
      "courseIds": courseIds,
    };
  }

  bool get isSubmitted => studentSubmission.isNotEmpty;
}