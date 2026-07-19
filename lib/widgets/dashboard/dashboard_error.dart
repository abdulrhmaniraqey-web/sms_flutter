import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class DashboardError extends StatelessWidget {
  final String message;
  final VoidCallback onDismiss;

  const DashboardError({
    super.key,
    required this.message,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: AppTheme.danger.withOpacity(.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    size: 42,
                    color: AppTheme.danger,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  "Something went wrong",
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: 160,
                  child: ElevatedButton(
                    onPressed: onDismiss,
                    child: const Text("Dismiss"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}