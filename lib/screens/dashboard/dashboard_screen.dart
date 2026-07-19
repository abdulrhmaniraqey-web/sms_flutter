import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/AssignmentProvider.dart';
import '../../providers/dashboard_provider.dart';

import '../../widgets/dashboard/assignment_donut_chart.dart';
import '../../widgets/dashboard/assignments_card.dart';
import '../../widgets/dashboard/attendance_card.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_loading.dart';
import '../../widgets/dashboard/performance_card.dart';
import '../../widgets/dashboard/performance_chart.dart';
import '../../widgets/dashboard/rank_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await Future.wait([
        context.read<DashboardProvider>().loadDashboard(),
        context.read<AssignmentProvider>().loadAssignments(),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = context.watch<DashboardProvider>();
    final assignmentProvider = context.watch<AssignmentProvider>();

    if (dashboardProvider.isLoading) {
      return const Scaffold(
        body: DashboardLoading(),
      );
    }

    if (dashboardProvider.errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Dashboard")),

        body: Center(
          child: Text(dashboardProvider.errorMessage!),
        ),
      );
    }

    if (dashboardProvider.dashboard == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Data"),
        ),
      );
    }

    final dashboard = dashboardProvider.dashboard!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            dashboardProvider.refresh(),
            assignmentProvider.refresh(),
          ]);
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 700;

            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DashboardHeader(),

                  const SizedBox(height: 20),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isTablet ? 2 : 1,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 220,
                    ),
                    itemBuilder: (context, index) {
                      switch (index) {
                        case 0:
                          return PerformanceCard(
                            performanceScore: dashboard.performanceScore,
                            performanceLabel:
                            dashboard.performanceLabel,
                          );

                        case 1:
                          return AttendanceDashboardCard(
                            presentPercentage:
                            dashboard.attendance.presentPercentage,
                            absenceCount:
                            dashboard.attendance.absenceCount,
                            lateCount:
                            dashboard.attendance.lateCount,
                          );

                        case 2:
                          return AssignmentCard(
                            completed: assignmentProvider.completedAssignments,
                            total: assignmentProvider.totalAssignments,
                          );

                        default:
                          return RankCard(
                            rank: dashboard.rank,
                            totalStudents: dashboard.totalStudents,
                          );
                      }
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 360,
                    child: PerformanceChart(
                      spots: const [
                        FlSpot(0, 72),
                        FlSpot(1, 78),
                        FlSpot(2, 82),
                        FlSpot(3, 80),
                        FlSpot(4, 90),
                        FlSpot(5, 88),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  AssignmentDonutChart(
                    completed: assignmentProvider.completedAssignments,
                    total: assignmentProvider.totalAssignments,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}