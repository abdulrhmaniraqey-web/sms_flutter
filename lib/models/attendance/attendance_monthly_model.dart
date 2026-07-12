class AttendanceMonthly {
  final int month;
  final int year;
  final int present;
  final int absent;
  final int late;
  final int permission;
  final double attendancePercentage;

  const AttendanceMonthly({
    required this.month,
    required this.year,
    required this.present,
    required this.absent,
    required this.late,
    required this.permission,
    required this.attendancePercentage,
  });

  factory AttendanceMonthly.fromJson(Map<String, dynamic> json) {
    return AttendanceMonthly(
      month: json["month"] ?? 0,
      year: json["year"] ?? 0,
      present: json["present"] ?? 0,
      absent: json["absent"] ?? 0,
      late: json["late"] ?? 0,
      permission: json["permission"] ?? 0,
      attendancePercentage:
      (json["attendancePercentage"] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "month": month,
      "year": year,
      "present": present,
      "absent": absent,
      "late": late,
      "permission": permission,
      "attendancePercentage": attendancePercentage,
    };
  }
}