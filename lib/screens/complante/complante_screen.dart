import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/complante.dart';
import '../../widgets/Complaint/complaint_card.dart';
import '../../widgets/Complaint/complaint_details_card.dart';
import '../../widgets/Complaint/complaint_dialog.dart';
import '../../widgets/Complaint/complaints_header.dart';
import '../../widgets/Complaint/complaints_loading.dart';
import '../../widgets/Complaint/complaints_nav.dart';
import '../../widgets/Complaint/complaints_section_header.dart';
import '../../widgets/Complaint/complaints_statistics.dart';
import '../../widgets/Complaint/empty_complaint_details.dart';
import '../../widgets/Complaint/empty_complaints.dart';

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({super.key});

  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ComplaintsProvider>().loadComplaints();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ComplaintsProvider>();

    if (provider.isLoading) {
      return const Scaffold(
        body: ComplaintsLoading(),
      );
    }

    if (provider.errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Complaints"),
        ),
        body: Center(
          child: Text(provider.errorMessage!),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Complaints"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("New"),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => ComplaintDialog(
              onSubmit: (title, description) async {
                await context.read<ComplaintsProvider>().createComplaint(
                  title: title,
                  description: description,
                );
              },
            ),
          );
        },
      ),

      body: RefreshIndicator(
        onRefresh: provider.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const ComplaintsNav(
              //   currentIndex: 0,
              // ),

              const SizedBox(height: 20),

              ComplaintsHeader(
                onCreateComplaint: () {
                  showDialog(
                    context: context,
                    builder: (_) => ComplaintDialog(
                      onSubmit: (title, description) async {
                        await context.read<ComplaintsProvider>().createComplaint(
                          title: title,
                          description: description,
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              if (provider.statistics != null)
                ComplaintsStatistics(
                  statistics: provider.statistics!,
                ),

              const SizedBox(height: 24),

              const ComplaintsSectionHeader(
                title: "My Complaints",
              ),

              const SizedBox(height: 16),

              if (provider.complaints.isEmpty)
                const EmptyComplaints()
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: provider.complaints.length,
                  itemBuilder: (context, index) {
                    final complaint = provider.complaints[index];

                    return ComplaintCard(
                      complaint: complaint,
                      onTap: () async {
                        await provider.loadComplaintDetails(
                          complaint.complaintId,
                        );
                      },
                    );
                  },
                ),

              const SizedBox(height: 24),

              const ComplaintsSectionHeader(
                title: "Complaint Details",
              ),

              const SizedBox(height: 16),

              if (provider.selectedComplaint == null)
                const EmptyComplaintDetails()
              else
                ComplaintDetailsCard(
                  complaint: provider.selectedComplaint!,
                ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}