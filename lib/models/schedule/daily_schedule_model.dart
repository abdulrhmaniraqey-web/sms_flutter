class SessionModel {
  final int id;
  final String className;
  final String courseName;
  final String teacherName;
  final int dayOfWeek;
  final String startAt;
  final String endAt;

  SessionModel({
    required this.id,
    required this.className,
    required this.courseName,
    required this.teacherName,
    required this.dayOfWeek,
    required this.startAt,
    required this.endAt,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'],
      className: json['className'],
      courseName: json['courseName'],
      teacherName: json['teacherName'],
      dayOfWeek: json['dayOfWeek'],
      startAt: json['startAt'],
      endAt: json['endAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'className': className,
      'courseName': courseName,
      'teacherName': teacherName,
      'dayOfWeek': dayOfWeek,
      'startAt': startAt,
      'endAt': endAt,
    };
  }
}