import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "👋 Welcome Back!",
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          "Are you ready to continue your academic journey?",
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}