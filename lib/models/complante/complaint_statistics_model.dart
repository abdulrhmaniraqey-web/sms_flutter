class ComplaintStatisticsModel {
  final int total;
  final int replied;
  final int pending;

  ComplaintStatisticsModel({
    required this.total,
    required this.replied,
    required this.pending,
  });

  factory ComplaintStatisticsModel.fromJson(Map<String, dynamic> json) {
    return ComplaintStatisticsModel(
      total: json["total"] ?? 0,
      replied: json["replied"] ?? 0,
      pending: json["pending"] ?? 0,
    );
  }
}