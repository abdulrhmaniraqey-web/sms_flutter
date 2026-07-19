import 'package:flutter/material.dart';


import '../../screens/marks/MarksDashboardScreen.dart';
import '../../screens/marks/MarksScreen.dart';

class MarksNav extends StatelessWidget {
  final int currentIndex;

  const MarksNav({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
            title: "Dashboard",
            index: 0,
            page: const MarksDashboardScreen(),
          ),
          _item(
            context,
            title: "Marks",
            index: 1,
            page: const MarksScreen(),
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
    final selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (selected) return;

          Navigator.push(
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
                ? const Color(0xff620000)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: selected
                    ? Colors.white
                    : const Color(0xff620000),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}