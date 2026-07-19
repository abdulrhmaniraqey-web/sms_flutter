import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AssignmentHeader extends StatelessWidget {
  const AssignmentHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.secondary.withOpacity(.25),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.assignment,
                size: 34,
                color: AppTheme.primary,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "My Assignments",
                    style: theme.textTheme.headlineSmall,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "View and Manage all Your Assignments",
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}