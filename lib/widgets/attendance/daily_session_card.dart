import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../models/attendance/attendance_daily_model.dart';




class DailySessionCard extends StatelessWidget {
  final AttendanceSession session;

  const DailySessionCard({
    super.key,
    required this.session,
  });

  Color _statusColor() {
    switch (session.status.toUpperCase()) {
      case "P":
      case "PRESENT":
        return AppTheme.success;

      case "A":
      case "ABSENT":
        return AppTheme.danger;

      case "L":
      case "LATE":
        return AppTheme.warning;

      default:
        return Colors.grey;
    }
  }

  String _statusText() {
    switch (session.status.toUpperCase()) {
      case "P":
        return "Present";

      case "A":
        return "Absent";

      case "L":
        return "Late";

      default:
        return session.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppTheme.secondary,
                  child: Text(
                    session.session.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        session.subject,
                        style: theme.textTheme.titleMedium,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        session.instructor,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor().withOpacity(.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _statusText(),
                    style: TextStyle(
                      color: _statusColor(),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Divider(),

            const SizedBox(height: 8),

            Row(
              children: [

                const Icon(
                  Icons.access_time,
                  size: 18,
                  color: Colors.grey,
                ),

                const SizedBox(width: 8),

                Text(
                  session.time,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}