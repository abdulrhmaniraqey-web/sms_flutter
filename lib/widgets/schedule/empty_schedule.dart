import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class EmptySchedule extends StatelessWidget {
  const EmptySchedule({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.secondary.withOpacity(.25),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.event_busy_outlined,
                  size: 36,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "No Schedule Found",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 10),

              Text(
                "There are no classes scheduled for today.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}