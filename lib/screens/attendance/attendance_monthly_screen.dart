import 'package:attend_flutter/core/theme/app_colors.dart';
import 'package:attend_flutter/providers/attendance_monthly_provider.dart';
import 'package:attend_flutter/widgets/attendance/attendance_nav.dart';
import 'package:attend_flutter/widgets/attendance/monthly_header.dart';
import 'package:attend_flutter/widgets/attendance/monthly_pie_chart.dart';
import 'package:attend_flutter/widgets/attendance/monthly_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../main_screen.dart';

class AttendanceMonthlyScreen extends StatefulWidget {
  const AttendanceMonthlyScreen({super.key});

  @override
  State<AttendanceMonthlyScreen> createState() =>
      _AttendanceMonthlyScreenState();
}

class _AttendanceMonthlyScreenState
    extends State<AttendanceMonthlyScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AttendanceMonthlyProvider>().loadMonthly();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceMonthlyProvider>();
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
        appBar: AppBar(
          title: const Text("Monthly Attendance"),
        ),
        body: Center(
          child: Text(provider.errorMessage!),
        ),
      );
    }

    if (provider.monthlyAttendance == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Monthly Attendance"),
        ),
        body: const Center(
          child: Text("No Data"),
        ),
      );
    }

    final monthly = provider.monthlyAttendance!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Monthly Attendance"),
        centerTitle: true,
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
        onRefresh: provider.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               AttendanceNav(
                currentIndex: 2, onChanged: () {  },
              ),

              const SizedBox(height: 20),

              MonthlyHeader(
                month: monthly.month,
                year: monthly.year,
                percentage: monthly.attendancePercentage,
              ),

              const SizedBox(height: 24),

              Text(
                "Monthly Summary",
                style: theme.textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 90,
                children: [
                  MonthlySummaryCard(
                    title: "Present",
                    value: monthly.present,
                    icon: Icons.check_circle,
                    color: AppTheme.success,
                  ),
                  MonthlySummaryCard(
                    title: "Absent",
                    value: monthly.absent,
                    icon: Icons.cancel,
                    color: AppTheme.danger,
                  ),
                  MonthlySummaryCard(
                    title: "Late",
                    value: monthly.late,
                    icon: Icons.schedule,
                    color: AppTheme.warning,
                  ),
                  MonthlySummaryCard(
                    title: "Permission",
                    value: monthly.permission,
                    icon: Icons.assignment_turned_in,
                    color: Colors.blue,
                  ),
                ],
              ),

              const SizedBox(height: 28),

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
                        child: MonthlyPieChart(
                          percentage: monthly.attendancePercentage,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}