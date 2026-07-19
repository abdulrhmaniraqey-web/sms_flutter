import 'package:intl/intl.dart';

class ComplaintDetailsModel {
  final int complaintId;
  final String title;
  final String description;
  final String submittedAt;
  final String? response;

  ComplaintDetailsModel({
    required this.complaintId,
    required this.title,
    required this.description,
    required this.submittedAt,
    this.response,
  });

  factory ComplaintDetailsModel.fromJson(Map<String, dynamic> json) {
    return ComplaintDetailsModel(
      complaintId: json["complaintId"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      submittedAt: json["submittedAt"] ?? "",
      response: json["response"],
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