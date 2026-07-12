class AttendanceOverview {
  final int totalDays;
  final int presentDays;
  final int absentDays;
  final int lateDays;
  final double attendancePercentage;
// normal constructor
  AttendanceOverview({
    required this.totalDays,
    required this.presentDays,
    required this.absentDays,
    required this.lateDays,
    required this.attendancePercentage,
  });
  // constructor to converet data from json to object
  factory AttendanceOverview.fromJson(Map<String, dynamic> json) {
    return AttendanceOverview(
      totalDays: json["totalDays"],
      presentDays: json["presentDays"],
      absentDays: json["absentDays"],
      lateDays: json["lateDays"],
      attendancePercentage:
      (json["attendancePercentage"] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "totalDays": totalDays,
      "presentDays": presentDays,
      "absentDays": absentDays,
      "lateDays": lateDays,
      "attendancePercentage": attendancePercentage,
    };
  }
}