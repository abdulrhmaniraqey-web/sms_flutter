import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MonthlyPieChart extends StatelessWidget {
  final double percentage;

  const MonthlyPieChart({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 260,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -90,
              centerSpaceRadius: 75,
              sectionsSpace: 4,
              borderData: FlBorderData(show: false),
              sections: [
                PieChartSectionData(
                  value: percentage,
                  radius: 22,
                  color: Colors.green,
                  title: "",
                ),
                PieChartSectionData(
                  value: 100 - percentage,
                  radius: 22,
                  color: Colors.grey.shade300,
                  title: "",
                ),
              ],
            ),
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${percentage.toStringAsFixed(1)}%",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Attendance",
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}