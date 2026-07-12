
import 'package:attend_flutter/providers/attendance_daily_provider.dart';
import 'package:attend_flutter/providers/attendance_monthly_provider.dart';
import 'package:attend_flutter/providers/attendance_provider.dart';
import 'package:attend_flutter/screens/attendance/attendance_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_colors.dart';

void main() {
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

        ChangeNotifierProvider(
          create: (_) => AttendanceDailyProvider(),
        ),

         ChangeNotifierProvider(
           create: (_) => AttendanceMonthlyProvider(),
         ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Attendance System',
        theme: AppTheme.lightTheme,
        home: const AttendanceScreen(),
      ),
    );
  }
}