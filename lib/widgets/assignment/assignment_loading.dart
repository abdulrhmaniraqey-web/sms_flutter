import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AssignmentLoading extends StatelessWidget {
  const AssignmentLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: AppTheme.primary,
            ),

            const SizedBox(height: 20),

            Text(
              "Loading Assignments...",
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            Text(
              "Please wait while we fetch your assignments.",
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}