import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';



class DailyHeader extends StatelessWidget {
  final String date;
  final double percentage;

  const DailyHeader({
    super.key,
    required this.date,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [

            const CircleAvatar(
              radius: 28,
              backgroundColor: AppTheme.secondary,
              child: Icon(
                Icons.calendar_today,
                color: AppTheme.primary,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Attendance Date",
                    style: theme.textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    date,
                    style: theme.textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppTheme.success.withOpacity(.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                "${percentage.toStringAsFixed(1)}%",
                style: const TextStyle(
                  color: AppTheme.success,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}