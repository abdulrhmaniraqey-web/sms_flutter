import 'package:attend_flutter/providers/attendance_daily_provider.dart';
import 'package:attend_flutter/screens/attendance/attendance_monthly_screen.dart';
import 'package:attend_flutter/screens/attendance/attendance_screen.dart';
import 'package:attend_flutter/widgets/attendance/DailySummaryCard.dart';
import 'package:attend_flutter/widgets/attendance/attendance_nav.dart';
import 'package:attend_flutter/widgets/attendance/daily_header.dart';
import 'package:attend_flutter/widgets/attendance/daily_session_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';

class AttendanceDailyScreen extends StatefulWidget {
  const AttendanceDailyScreen({super.key});

  @override
  State<AttendanceDailyScreen> createState() =>
      _AttendanceDailyScreenState();
}

class _AttendanceDailyScreenState extends State<AttendanceDailyScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AttendanceDailyProvider>().loadDailyAttendance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceDailyProvider>();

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
          title: const Text("Daily Attendance"),
        ),
        body: Center(
          child: Text(provider.errorMessage!),
        ),
      );
    }

    if (provider.dailyAttendance == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Data"),
        ),
      );
    }

    final daily = provider.dailyAttendance!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Attendance"),
        centerTitle: true,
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
                currentIndex: 1,
                onChanged: () {
                  switch (1) {
                    case 0:
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AttendanceScreen(),
                        ),
                      );
                      break;

                    case 1:
                      break;

                    case 2:
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const AttendanceMonthlyScreen(),
                        ),
                      );
                      break;
                  }
                },
              ),

              const SizedBox(height: 20),

              DailyHeader(
                date: daily.date,
                percentage: daily.attendancePercentage,
              ),

              const SizedBox(height: 24),

              Text(
                "Today's Summary",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 2.2,
                children: [
                  DailySummaryCard(
                    title: "Sessions",
                    value: daily.totalSessions,
                    icon: Icons.calendar_today,
                    color: AppTheme.primary,
                  ),
                  DailySummaryCard(
                    title: "Present",
                    value: daily.present,
                    icon: Icons.check_circle,
                    color: AppTheme.success,
                  ),
                  DailySummaryCard(
                    title: "Absent",
                    value: daily.absent,
                    icon: Icons.cancel,
                    color: AppTheme.danger,
                  ),
                  DailySummaryCard(
                    title: "Late",
                    value: daily.late,
                    icon: Icons.schedule,
                    color: AppTheme.warning,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                "Sessions",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 14),

              if (daily.attendanceList.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(
                      child: Text("No Sessions Found"),
                    ),
                  ),
                )
              else
                ...daily.attendanceList.map(
                      (session) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DailySessionCard(
                      session: session,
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