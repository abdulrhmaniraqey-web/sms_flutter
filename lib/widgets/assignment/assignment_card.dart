import 'package:flutter/material.dart';
import 'package:intl/intl.dart';




import '../../core/theme/app_colors.dart';
import '../../models/assiment/assignment_model.dart';
import 'assignment_action_button.dart';
import 'assignment_status.dart';

class AssignmentCard extends StatelessWidget {
  final AssignmentModel assignment;
  final VoidCallback onView;

  const AssignmentCard({
    super.key,
    required this.assignment,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title
            Text(
              assignment.name,
              style: theme.textTheme.titleLarge,
            ),

            const SizedBox(height: 16),

            /// Status
            const AssignmentStatus(
              status: AssignmentStatusType.graded,
            ),

            const SizedBox(height: 18),

            /// Deadline
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  "Deadline",
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                Text(
                  DateFormat("dd MMM yyyy").format(
                    assignment.deadline,
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// Subject
            Row(
              children: [
                const Icon(
                  Icons.menu_book,
                  size: 18,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  "Subject",
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.secondary.withOpacity(.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    assignment.courseIds.isEmpty
                        ? "-"
                        : assignment.courseIds.join(", "),
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            SizedBox(

              width: double.infinity,
              child: AssignmentActionButton(
                onPressed: onView,

              ),
            ),
          ],
        ),
      ),
    );
  }
}