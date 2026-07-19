
import 'package:attend_flutter/providers/attendance_provider.dart';
import 'package:attend_flutter/widgets/attendance/attendance_card.dart';
import 'package:attend_flutter/widgets/attendance/attendance_header.dart';
import 'package:attend_flutter/widgets/attendance/attendance_nav.dart';
import 'package:attend_flutter/widgets/attendance/line_chart.dart';
import 'package:attend_flutter/widgets/attendance/radial_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../main_screen.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AttendanceProvider>().loadAttendance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final theme = Theme.of(context);

    if (provider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (provider.errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Attendance")),
        body: Center(
          child: Text(provider.errorMessage!),
        ),
      );
    }

    if (provider.attendance == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Data"),
        ),
      );
    }

    final attendance = provider.attendance!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
          leading: IconButton(onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MainScreen(),
              ),
            );
}, icon:Icon(Icons.arrow_back_ios),color: Colors.black,)
      ),
      body: RefreshIndicator(
        onRefresh: provider.refreshOverview,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AttendanceNav(
                currentIndex: 0, onChanged: () {},
              ),

              const SizedBox(height: 20),

              AttendanceHeader(
                attendancePercentage: attendance.attendancePercentage,
              ),

              const SizedBox(height: 24),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.6,
                children: [
                  AttendanceCard(
                    title: "Total Days",
                    value: attendance.totalDays,
                    icon: Icons.calendar_month,
                    iconBackgroundColor: AppTheme.primary,
                    titleColor: AppTheme.primary,
                  ),
                  AttendanceCard(
                    title: "Present Days",
                    value: attendance.presentDays,
                    icon: Icons.check_circle,
                    iconBackgroundColor: AppTheme.success,
                    titleColor: AppTheme.success,
                  ),
                  AttendanceCard(
                    title: "Absent Days",
                    value: attendance.absentDays,
                    icon: Icons.cancel,
                    iconBackgroundColor: AppTheme.danger,
                    titleColor: AppTheme.danger,
                  ),
                  AttendanceCard(
                    title: "Late Days",
                    value: attendance.lateDays,
                    icon: Icons.access_time,
                    iconBackgroundColor: AppTheme.warning,
                    titleColor: AppTheme.warning,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Attendance Percentage",
                        style: theme.textTheme.titleLarge,
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: RadialChart(
                          percentage: attendance.attendancePercentage,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Monthly Attendance",
                        style: theme.textTheme.titleLarge,
                      ),

                      const SizedBox(height: 20),

                      AttendanceLineChart(
                        spots: const [
                          FlSpot(0, 95),
                          FlSpot(1, 92),
                          FlSpot(2, 97),
                          FlSpot(3, 91),
                          FlSpot(4, 96),
                          FlSpot(5, 94),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}