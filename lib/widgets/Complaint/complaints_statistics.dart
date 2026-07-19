import 'package:flutter/material.dart';

import '../../models/complante/complaint_statistics_model.dart';
import 'complaint_statistics_card.dart';

class ComplaintsStatistics extends StatelessWidget {
  final ComplaintStatisticsModel statistics;

  const ComplaintsStatistics({
    super.key,
    required this.statistics,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 700 ? 3 : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 95,
          ),
          itemBuilder: (context, index) {
            switch (index) {
              case 0:
                return ComplaintStatisticsCard(
                  title: "Total",
                  value: statistics.total.toString(),
                  icon: Icons.receipt_long,
                  color: Colors.blue,
                );

              case 1:
                return ComplaintStatisticsCard(
                  title: "Replied",
                  value: statistics.replied.toString(),
                  icon: Icons.check_circle,
                  color: Colors.green,
                );

              default:
                return ComplaintStatisticsCard(
                  title: "Pending",
                  value: statistics.pending.toString(),
                  icon: Icons.schedule,
                  color: Colors.orange,
                );
            }
          },
        );
      },
    );
  }
}