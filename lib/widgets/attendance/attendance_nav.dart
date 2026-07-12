import 'package:attend_flutter/screens/attendance/attendance_daily_screen.dart';
import 'package:attend_flutter/screens/attendance/attendance_screen.dart';
import 'package:flutter/material.dart';

import '../../screens/attendance/attendance_monthly_screen.dart';

class AttendanceNav extends StatelessWidget {
  final int currentIndex;

  const AttendanceNav({
    super.key,
    required this.currentIndex, required Null Function() onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          _item(
            context,
            title: "Overview",
            index: 0,
            page: const AttendanceScreen(),
          ),
          _item(
            context,
            title: "Daily",
            index: 1,
            page: const AttendanceDailyScreen(),
          ),
           _item(
           context,
             title: "Monthly",
             index: 2,
              page: const AttendanceMonthlyScreen(),
           ),
        ],
      ),
    );
  }

  Widget _item(
      BuildContext context, {
        required String title,
        required int index,
        required Widget page,
      }) {
    final bool selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (selected) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => page,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xff05172F)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xff05172F),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}