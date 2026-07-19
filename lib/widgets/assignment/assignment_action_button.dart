import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AssignmentActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AssignmentActionButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(
          Icons.visibility_outlined,
          size: 18,
        ),
        label: const Text("View"),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.danger,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}