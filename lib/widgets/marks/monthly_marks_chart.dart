import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../models/Marks/monthly_marks_model.dart';

class MonthlyMarksChart extends StatelessWidget {
  final List<MonthlyMarksModel> monthlyMarks;

  const MonthlyMarksChart({
    super.key,
    required this.monthlyMarks,
  });

  @override
  Widget build(BuildContext context) {
    if (monthlyMarks.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: Text("No Monthly Data"),
          ),
        ),
      );
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Monthly Performance",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 280,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  maxY: 100,

                  gridData: const FlGridData(
                    show: true,
                    drawVerticalLine: true,
                  ),

                  borderData: FlBorderData(show: false),

                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),

                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 35,
                        interval: 20,
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 35,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();

                          if (index < 0 || index >= monthlyMarks.length) {
                            return const SizedBox();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              monthlyMarks[index].month,
                              style: const TextStyle(fontSize: 11),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      barWidth: 4,
                      dotData: const FlDotData(show: true),

                      spots: List.generate(
                        monthlyMarks.length,
                            (index) {
                          final month = monthlyMarks[index];

                          double average = 0;

                          if (month.subjects.isNotEmpty) {
                            average = month.subjects
                                .map((e) => e.percentage)
                                .reduce((a, b) => a + b) /
                                month.subjects.length;
                          }

                          return FlSpot(
                            index.toDouble(),
                            average,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}