class DashboardModel {
  final double performanceScore;
  final String performanceLabel;
  final int rank;
  final int totalStudents;
  final DashboardAttendanceOverview attendance;

  DashboardModel({
    required this.performanceScore,
    required this.performanceLabel,
    required this.rank,
    required this.totalStudents,
    required this.attendance,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      performanceScore: (json["performanceScore"] ?? 0).toDouble(),
      performanceLabel: json["performanceLabel"] ?? "",
      rank: json["rank"] ?? 0,
      totalStudents: json["totalStudents"] ?? 0,
      attendance: DashboardAttendanceOverview.fromJson(
        json["attendance"] ?? {},
      ),
    );
  }
}

class DashboardAttendanceOverview {
  final double presentPercentage;
  final int absenceCount;
  final int lateCount;

  DashboardAttendanceOverview({
    required this.presentPercentage,
    required this.absenceCount,
    required this.lateCount,
  });

  factory DashboardAttendanceOverview.fromJson(Map<String, dynamic> json) {
    return DashboardAttendanceOverview(
      presentPercentage: (json["presentPercentage"] ?? 0).toDouble(),
      absenceCount: json["absenceCount"] ?? 0,
      lateCount: json["LateCount"] ?? json["lateCount"] ?? 0,
    );
  }
}