import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../models/Marks/subject_average_model.dart';

class SubjectsAverageChart extends StatelessWidget {
  final List<SubjectAverageModel> subjects;

  const SubjectsAverageChart({
    super.key,
    required this.subjects,
  });

  @override
  Widget build(BuildContext context) {
    if (subjects.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: Text("No subject averages"),
          ),
        ),
      );
    }

    final colors = <Color>[
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.red,
      Colors.purple,
      Colors.teal,
      Colors.brown,
      Colors.indigo,
      Colors.cyan,
      Colors.pink,
    ];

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
              "Subjects Average",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 260,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: PieChart(
                      PieChartData(
                        centerSpaceRadius: 45,
                        sectionsSpace: 3,
                        sections: List.generate(
                          subjects.length,
                              (index) {
                            final item = subjects[index];

                            return PieChartSectionData(
                              value: item.percentage,
                              title:
                              "${item.percentage.toStringAsFixed(0)}%",
                              radius: 65,
                              color: colors[index % colors.length],
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: subjects.length,
                      itemBuilder: (_, index) {
                        final item = subjects[index];

                        return Padding(
                          padding:
                          const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: colors[index % colors.length],
                                  shape: BoxShape.circle,
                                ),
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  item.subject,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              Text(
                                "${item.percentage.toStringAsFixed(1)}%",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}