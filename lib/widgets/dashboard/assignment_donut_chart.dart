import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AssignmentDonutChart extends StatelessWidget {
  final int completed;
  final int total;

  const AssignmentDonutChart({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final remaining = total - completed;

    final completedPercentage =
    total == 0 ? 0 : ((completed / total) * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Assignments Completion",
              style: theme.textTheme.titleLarge,
            ),

            const SizedBox(height: 4),

            Text(
              "Submitted vs Remaining",
              style: theme.textTheme.bodySmall,
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            centerSpaceRadius: 52,
                            sectionsSpace: 4,
                            startDegreeOffset: -90,
                            borderData: FlBorderData(show: false),
                            sections: [
                              PieChartSectionData(
                                value: completed.toDouble(),
                                color: AppTheme.success,
                                radius: 18,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: remaining.toDouble(),
                                color: Colors.grey.shade300,
                                radius: 18,
                                showTitle: false,
                              ),
                            ],
                          ),
                        ),

                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "$completedPercentage%",
                              style: theme.textTheme.headlineSmall,
                            ),
                            Text(
                              "Completed",
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _legend(
                        color: AppTheme.success,
                        title: "Completed",
                        value:
                        "$completed ($completedPercentage%)",
                      ),

                      const SizedBox(height: 18),

                      _legend(
                        color: Colors.grey,
                        title: "Remaining",
                        value:
                        "$remaining (${100 - completedPercentage}%)",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _legend({
    required Color color,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}