import 'package:flutter/material.dart';

import 'assignment/assignment_screen.dart';
import 'attendance/attendance_screen.dart';
import 'complante/complante_screen.dart';
import 'dashboard/dashboard_screen.dart';
import 'marks/MarksScreen.dart';
import 'schedule/daily_schedule_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardScreen(),
    AttendanceScreen(),
    MarksScreen(),
    AssignmentScreen(),
    ScheduleScreen(),
    ComplaintsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;

    return Scaffold(
      body: SafeArea(
        child: _pages[_currentIndex],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(10),
          ),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              height: 75,

              backgroundColor: Colors.white,

              indicatorColor: primary.withOpacity(.15),

              labelTextStyle:
              MaterialStateProperty.resolveWith<TextStyle>(
                    (states) {
                  final selected =
                  states.contains(MaterialState.selected);

                  return TextStyle(
                    fontSize: selected ? 12 : 10,
                    fontWeight: selected
                        ? FontWeight.bold
                        : FontWeight.w500,
                    color: selected
                        ? primary
                        : Colors.grey.shade700,
                  );
                },
              ),

              iconTheme:
              MaterialStateProperty.resolveWith<IconThemeData>(
                    (states) {
                  final selected =
                  states.contains(MaterialState.selected);

                  return IconThemeData(
                    size: selected ? 20 : 27,
                    color: selected
                        ? primary
                        : Colors.grey.shade600,
                  );
                },
              ),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,

              backgroundColor: Colors.white,

              labelBehavior:
              NavigationDestinationLabelBehavior.alwaysShow,

              animationDuration:
              const Duration(milliseconds: 300),

              onDestinationSelected: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },

              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.space_dashboard_outlined),
                  selectedIcon:
                  Icon(Icons.space_dashboard_rounded),
                  label: "Home",
                ),
                NavigationDestination(
                  icon: Icon(Icons.how_to_reg_outlined),
                  selectedIcon:
                  Icon(Icons.how_to_reg_rounded),
                  label: "Attendance",
                ),
                NavigationDestination(
                  icon: Icon(Icons.auto_graph_outlined),
                  selectedIcon:
                  Icon(Icons.auto_graph_rounded),
                  label: "Marks",
                ),
                NavigationDestination(
                  icon: Icon(Icons.task_alt_outlined),
                  selectedIcon:
                  Icon(Icons.task_alt_rounded),
                  label: "Tasks",
                ),
                NavigationDestination(
                  icon: Icon(Icons.event_note_outlined),
                  selectedIcon:
                  Icon(Icons.event_note_rounded),
                  label: "Schedule",
                ),
                NavigationDestination(
                  icon: Icon(Icons.support_agent_outlined),
                  selectedIcon:
                  Icon(Icons.support_agent_rounded),
                  label: "Support",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}