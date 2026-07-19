import 'package:flutter/material.dart';

import '../../models/complante/complaint_details_model.dart';

class ComplaintDetailsCard extends StatelessWidget {
  final ComplaintDetailsModel complaint;

  const ComplaintDetailsCard({
    super.key,
    required this.complaint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              complaint.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _InfoRow(
              icon: Icons.calendar_today_outlined,
              title: "Submitted",
              value: complaint.formattedDateTime,
            ),

            const SizedBox(height: 12),

            _InfoRow(
              icon: Icons.tag,
              title: "Complaint ID",
              value: complaint.complaintId.toString(),
            ),

            const Divider(height: 32),

            Text(
              "Description",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              complaint.description,
              style: theme.textTheme.bodyLarge,
            ),

            const SizedBox(height: 24),

            Text(
              "Response",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                complaint.response?.isNotEmpty == true
                    ? complaint.response!
                    : "No response yet.",
                style: TextStyle(
                  color: complaint.response?.isNotEmpty == true
                      ? Colors.black87
                      : Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.black,
        ),

        const SizedBox(width: 10),

        Text(
          "$title:",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            value,
            softWrap: true,
          ),
        ),
      ],
    );
  }
}