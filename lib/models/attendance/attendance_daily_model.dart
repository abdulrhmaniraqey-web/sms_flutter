class AttendanceSession {
  final int session;
  final String time;
  final String subject;
  final String instructor;
  final String status;

  AttendanceSession({
    required this.session,
    required this.time,
    required this.subject,
    required this.instructor,
    required this.status,
  });

  factory AttendanceSession.fromJson(Map<String, dynamic> json) {
    return AttendanceSession(
      session: json["session"] as int,
      time: json["time"] as String,
      subject: json["subject"] as String,
      instructor: json["instructor"] as String,
      status: json["status"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "session": session,
      "time": time,
      "subject": subject,
      "instructor": instructor,
      "status": status,
    };
  }
}

class AttendanceDaily {
  final String date;
  final int totalSessions;
  final int present;
  final int absent;
  final int late;
  final double attendancePercentage;
  final List<AttendanceSession> attendanceList;

  AttendanceDaily({
    required this.date,
    required this.totalSessions,
    required this.present,
    required this.absent,
    required this.late,
    required this.attendancePercentage,
    required this.attendanceList,
  });

  factory AttendanceDaily.fromJson(Map<String, dynamic> json) {
    return AttendanceDaily(
      date: json["date"] as String,
      totalSessions: json["totalSessions"] as int,
      present: json["present"] as int,
      absent: json["absent"] as int,
      late: json["late"] as int,
      attendancePercentage:
      (json["attendancePercentage"] as num).toDouble(),
      attendanceList: (json["attendanceList"] as List<dynamic>)
          .map((e) => AttendanceSession.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "totalSessions": totalSessions,
      "present": present,
      "absent": absent,
      "late": late,
      "attendancePercentage": attendancePercentage,
      "attendanceList":
      attendanceList.map((e) => e.toJson()).toList(),
    };
  }
}