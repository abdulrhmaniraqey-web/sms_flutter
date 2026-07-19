import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/marks_provider.dart';
import '../../widgets/marks/MarkCard.dart';
import '../../widgets/marks/marks_loading.dart';
import '../../widgets/marks/marks_nav.dart';
import '../../widgets/marks/subject_dropdown.dart';
import '../main_screen.dart';

class MarksScreen extends StatefulWidget {
  const MarksScreen({super.key});

  @override
  State<MarksScreen> createState() => _MarksScreenState();
}

class _MarksScreenState extends State<MarksScreen> {
  String selectedSubject = "All Subjects";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MarksProvider>().loadMarks();
    });
  }

  @override
  Widget build(BuildContext context) {



    final provider = context.watch<MarksProvider>();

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

    // أسماء المواد بدون تكرار
    final subjects = [
      "All Subjects",
      ...provider.marks
          .map((e) => e.courseName)
          .toSet()
          ,
    ];

    // فلترة الدرجات
    final filteredMarks = selectedSubject == "All Subjects"
        ? provider.marks
        : provider.marks
        .where((e) => e.courseName == selectedSubject)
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
                currentIndex: 1,
              ),

              const SizedBox(height: 20),

              SubjectDropdown(
                subjects: subjects,
                selectedSubject: selectedSubject,
                onChanged: (value) async {
                  if (value == null) return;

                  setState(() {
                    selectedSubject = value;
                  });
                },
              ),

              const SizedBox(height: 24),

              if (filteredMarks.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Center(
                      child: Text("No Marks Found"),
                    ),
                  ),
                )
              else
                ...filteredMarks.map(
                      (mark) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: MarkCard(
                      mark: mark,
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