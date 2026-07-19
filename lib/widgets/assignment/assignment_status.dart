import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum AssignmentStatusType {
  graded,
  submitted,
  pending,
  overdue,
}

class AssignmentStatus extends StatelessWidget {
  final AssignmentStatusType status;

  const AssignmentStatus({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color background;
    Color foreground;
    String text;
    IconData icon;

    switch (status) {
      case AssignmentStatusType.graded:
        background = Colors.green.shade50;
        foreground = AppTheme.success;
        text = "Graded";
        icon = Icons.check_circle;
        break;

      case AssignmentStatusType.submitted:
        background = Colors.blue.shade50;
        foreground = Colors.blue;
        text = "Submitted";
        icon = Icons.upload_file;
        break;

      case AssignmentStatusType.pending:
        background = Colors.orange.shade50;
        foreground = Colors.orange;
        text = "Pending";
        icon = Icons.schedule;
        break;

      case AssignmentStatusType.overdue:
        background = Colors.red.shade50;
        foreground = AppTheme.danger;
        text = "Overdue";
        icon = Icons.error;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: foreground,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: foreground,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}