class EndPoints {
  EndPoints._();

  static const String baseUrl = "http://10.0.2.2:8080/api/v1";

  // Authentication
  static const String login = "/auth/login";
  static const String changePassword = "/auth/change-password";

  // Dashboard
  static const String dashboard = "/dashboard";

  // Attendance
  static const String attendanceOverview = "/attendance/overview";
  static const String attendanceDaily = "/attendance/daily";
  static const String attendanceMonthly = "/attendance/monthly";

  // Assignments
  static const String assignments = "/assignments";

  // Marks
  static const String marks = "/marks";

  // Profile
  static const String profile = "/profile";

  // Notifications
  static const String notifications = "/notifications";
}