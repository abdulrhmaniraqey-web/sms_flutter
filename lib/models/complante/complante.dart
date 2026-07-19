import 'package:intl/intl.dart';

class ComplaintModel {
  final int complaintId;
  final String title;
  final String status;
  final String submittedAt;

  ComplaintModel({
    required this.complaintId,
    required this.title,
    required this.status,
    required this.submittedAt,
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      complaintId: json["complaintId"] ?? 0,
      title: json["title"] ?? "",
      status: json["status"] ?? "PENDING",
      submittedAt: json["submittedAt"] ?? "",
    );
  }

  String get formattedDate {
    if (submittedAt.isEmpty) return "";

    final date = DateTime.parse(submittedAt);
    return DateFormat('dd/MM/yyyy').format(date);
  }

  String get formattedTime {
    if (submittedAt.isEmpty) return "";

    final date = DateTime.parse(submittedAt);
    return DateFormat('HH:mm').format(date);
  }

  String get formattedDateTime {
    if (submittedAt.isEmpty) return "";

    final date = DateTime.parse(submittedAt);
    return DateFormat('dd/MM/yyyy - HH:mm').format(date);
  }
}