import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/Marks/monthly_marks_model.dart';
import '../../providers/marks_dashboard_provider.dart';
import '../../widgets/marks/marks_header.dart';
import '../../widgets/marks/marks_loading.dart';
import '../../widgets/marks/marks_nav.dart';
import '../../widgets/marks/marks_summary_card.dart';
import '../../widgets/marks/monthly_marks_chart.dart';
import '../../widgets/marks/monthly_marks_table.dart';
import '../../widgets/marks/subject_dropdown.dart';
import '../../widgets/marks/subjects_average_chart.dart';
import '../main_screen.dart';

class MarksDashboardScreen extends StatefulWidget {
  const MarksDashboardScreen({super.key});

  @override
  State<MarksDashboardScreen> createState() =>
      _MarksDashboardScreenState();
}

class _MarksDashboardScreenState extends State<MarksDashboardScreen> {
  String selectedSubject = "All Subjects";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MarksDashboardProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarksDashboardProvider>();

    if (provider.isLoading) {
      return const Scaffold(
        body: MarksLoading(),
      );
    }

    // if (provider.errorMessage != null) {
    //   return Scaffold(
    //     appBar: AppBar(
    //       title: const Text("Marks"),
    //       centerTitle: true,
    //     ),
    //     body: Center(
    //       child: Text(provider.errorMessage!),
    //     ),
    //   );
    // }

    if (provider.dashboard == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Data"),
        ),
      );
    }

    final dashboard = provider.dashboard!;

    final subjects = [
      "All Subjects",
      ...dashboard.subjectAverages.map((e) => e.subject),
    ];

    final monthlyMarks = selectedSubject == "All Subjects"
        ? dashboard.monthlyMarks
        : dashboard.monthlyMarks
        .map(
          (month) => MonthlyMarksModel(
        month: month.month,
        subjects: month.subjects
            .where((s) => s.subject == selectedSubject)
            .toList(),
      ),
    )
        .where((m) => m.subjects.isNotEmpty)
        .toList();

    final subjectAverages = selectedSubject == "All Subjects"
        ? dashboard.subjectAverages
        : dashboard.subjectAverages
        .where((e) => e.subject == selectedSubject)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Marks"),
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
              const MarksNav(
                currentIndex: 0,
              ),

              const SizedBox(height: 20),

              MarksHeader(
                averagePercentage: dashboard.averagePercentage,
                academicRank: dashboard.academicRank,
              ),

              const SizedBox(height: 20),

              SubjectDropdown(
                subjects: subjects,
                selectedSubject: selectedSubject,
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    selectedSubject = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.8,
                children: [
                  MarksSummaryCard(
                    title: "Average",
                    value:
                    "${dashboard.averagePercentage.toStringAsFixed(1)}%",
                    icon: Icons.analytics,
                    color: Colors.blue,
                  ),

                  MarksSummaryCard(
                    title: "Highest",
                    value: dashboard.highestMark.toStringAsFixed(1),
                    icon: Icons.arrow_upward,
                    color: Colors.green,
                  ),

                  MarksSummaryCard(
                    title: "Lowest",
                    value: dashboard.lowestMark.toStringAsFixed(1),
                    icon: Icons.arrow_downward,
                    color: Colors.red,
                  ),

                  MarksSummaryCard(
                    title: "Subjects",
                    value: dashboard.totalSubjects.toString(),
                    icon: Icons.menu_book,
                    color: Colors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              MonthlyMarksChart(
                monthlyMarks: monthlyMarks,
              ),

              const SizedBox(height: 24),

              SubjectsAverageChart(
                subjects: subjectAverages,
              ),

              const SizedBox(height: 24),

              MonthlyMarksTable(
                monthlyMarks: monthlyMarks,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}