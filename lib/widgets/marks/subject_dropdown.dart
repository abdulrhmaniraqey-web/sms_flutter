import 'package:flutter/material.dart';

class SubjectDropdown extends StatelessWidget {
  final List<String> subjects;
  final String selectedSubject;
  final ValueChanged<String?> onChanged;

  const SubjectDropdown({
    super.key,
    required this.subjects,
    required this.selectedSubject,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedSubject,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down_rounded),
            items: subjects.map((subject) {
              return DropdownMenuItem<String>(
                value: subject,
                child: Text(
                  subject,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }
}