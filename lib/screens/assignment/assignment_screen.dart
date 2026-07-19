import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../providers/AssignmentProvider.dart';
import '../../widgets/assignment/assignment_card.dart';
import '../../widgets/assignment/assignment_empty.dart';
import '../../widgets/assignment/assignment_header.dart';
import '../../widgets/assignment/assignment_loading.dart';
import '../main_screen.dart';

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AssignmentProvider>().loadAssignments();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssignmentProvider>();

    if (provider.isLoading) {
      return const Scaffold(
        body: AssignmentLoading(),
      );
    }

    if (provider.errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Assignments"),
          centerTitle: true,

        ),
        body: Center(
          child: Text(provider.errorMessage!),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignments"),
        centerTitle: true,
          // leading: IconButton(onPressed: (){
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //       builder: (context) => const MainScreen(),
          //     ),
          //   );
          // }, icon:Icon(Icons.arrow_back_ios),color: Colors.black,)
      ),
      body: RefreshIndicator(
        onRefresh: provider.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AssignmentHeader(),

              const SizedBox(height: 24),

              if (provider.assignments.isEmpty)
                const AssignmentEmpty()
              else
                ...provider.assignments.map(
                      (assignment) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: AssignmentCard(
                      assignment: assignment,
                      onView: () {
                        // TODO: Open Assignment Details
                      },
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