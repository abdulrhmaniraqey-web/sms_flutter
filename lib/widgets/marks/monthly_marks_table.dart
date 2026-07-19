import 'package:flutter/material.dart';

import '../../models/Marks/monthly_marks_model.dart';

class MonthlyMarksTable extends StatelessWidget {
  final List<MonthlyMarksModel> monthlyMarks;

  const MonthlyMarksTable({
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
            child: Text("No monthly marks"),
          ),
        ),
      );
    }

    final subjects = monthlyMarks.first.subjects;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: 22,
            headingRowHeight: 45,
            dataRowMinHeight: 42,
            columns: [
              const DataColumn(
                label: Text(
                  "Month",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              ...subjects.map(
                    (e) => DataColumn(
                  label: Text(
                    e.subject,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
            rows: monthlyMarks.map((month) {
              return DataRow(
                cells: [
                  DataCell(Text(month.month)),

                  ...month.subjects.map(
                        (subject) => DataCell(
                      Text(
                        "${subject.percentage.toStringAsFixed(1)}%",
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}