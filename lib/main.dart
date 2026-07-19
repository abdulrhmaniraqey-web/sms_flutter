import 'package:attend_flutter/core/storage/secure_storage.dart';
import 'package:attend_flutter/providers/AssignmentProvider.dart';
import 'package:attend_flutter/providers/attendance_daily_provider.dart';
import 'package:attend_flutter/providers/attendance_monthly_provider.dart';
import 'package:attend_flutter/providers/attendance_provider.dart';
import 'package:attend_flutter/providers/complante.dart';
import 'package:attend_flutter/providers/daily_schedule_provider.dart';
import 'package:attend_flutter/providers/dashboard_provider.dart';
import 'package:attend_flutter/providers/marks_dashboard_provider.dart';
import 'package:attend_flutter/providers/marks_provider.dart';
import 'package:attend_flutter/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // للتطوير فقط
  await SecureStorage.clear();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AttendanceProvider(),
        ),
        // ChangeNotifierProvider(
        //   create: (_) => AttendanceDailyProvider(),
        // ),
        ChangeNotifierProvider(
          create: (_) => AttendanceMonthlyProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => MarksDashboardProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => MarksProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => AssignmentProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ScheduleProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ComplaintsProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Attendance System',
        theme: AppTheme.lightTheme,
        home: const MainScreen(),
      ),
    );
  }
}