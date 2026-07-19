class EndPoints {
  EndPoints._();

  static const String baseUrl = "http://192.168.100.69:8080/api/v1";

  // Authentication
  static const String login = "/auth/login";
  static const String changePassword = "/auth/change-password";

  // Dashboard
  static const String dashboard = "/dashboard/";

  // Attendance
  static const String attendanceOverview = "/attendance/overview";
  static const String attendanceDaily = "/attendance/daily";
  static const String attendanceMonthly = "/attendance/monthly";

  // Schedule
  static const String schedule = "/schedule";

  // Assignments
  static const String assignments = "/assignments";

  // Marks
  static const String marks = "/marks";

  // Profile
  static const String profile = "/profile";

  // Notifications
  static const String notifications = "/notifications";

  // Complaints
  static const String complaints = "/student/complaints";
  static const String complaintStatistics = "$complaints/statistics";
  }
