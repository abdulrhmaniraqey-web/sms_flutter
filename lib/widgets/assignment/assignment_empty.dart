import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AssignmentEmpty extends StatelessWidget {
  const AssignmentEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 40,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 70,
              color: Colors.grey.shade400,
            ),

            const SizedBox(height: 18),

            Text(
              "No Assignments Found",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 8),

            Text(
              "There are no assignments available at the moment.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.refresh,
                color: AppTheme.primary,
              ),
              label: const Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }
}