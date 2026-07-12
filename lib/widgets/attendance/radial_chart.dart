import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class RadialChart extends StatelessWidget {
  final double percentage;

  const RadialChart({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              centerSpaceRadius: 100,
              sectionsSpace: 10,
              startDegreeOffset: -90,
              sections: [
                PieChartSectionData(
                  value: percentage,
                  radius: 18,
                  color: Colors.green,
                  title: "",
                ),
                PieChartSectionData(
                  value: 100 - percentage,
                  radius: 18,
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
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff05172F),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Attendance",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}