import 'package:flutter/material.dart';

import '../../models/Marks/mark_model.dart';

class MarkCard extends StatelessWidget {
  final MarkModel mark;
  final VoidCallback? onTap;

  const MarkCard({
    super.key,
    required this.mark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool approved = mark.isApproved;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blue.withOpacity(.12),
                    child: const Icon(
                      Icons.menu_book,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mark.courseName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          mark.typeName,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    approved
                        ? Icons.verified
                        : Icons.hourglass_top,
                    color: approved
                        ? Colors.green
                        : Colors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  const Icon(
                    Icons.score,
                    size: 18,
                    color: Colors.blueGrey,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    "Score",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    "${mark.score} / ${mark.maxScore}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 18,
                    color: Colors.blueGrey,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    mark.feedbackDate,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: approved
                          ? Colors.green.withOpacity(.12)
                          : Colors.orange.withOpacity(.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      approved ? "Approved" : "Pending",
                      style: TextStyle(
                        color: approved
                            ? Colors.green
                            : Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              if ((mark.feedback?.isNotEmpty ?? false) ||
                  (mark.notes?.isNotEmpty ?? false)) ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),

                if (mark.feedback != null &&
                    mark.feedback!.isNotEmpty)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.feedback,
                        size: 18,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(mark.feedback!),
                      ),
                    ],
                  ),

                if (mark.notes != null &&
                    mark.notes!.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.note,
                        size: 18,
                        color: Colors.deepPurple,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(mark.notes!),
                      ),
                    ],
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}