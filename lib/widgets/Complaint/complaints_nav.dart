// import 'package:flutter/material.dart';
//
// import '../../core/theme/app_colors.dart';
//
// class ComplaintsNav extends StatelessWidget {
//   final int currentIndex;
//   final ValueChanged<int>? onTap;
//
//   const ComplaintsNav({
//     super.key,
//     required this.currentIndex,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 55,
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           _NavItem(
//             title: "Complaints",
//             icon: Icons.support_agent_rounded,
//             isSelected: currentIndex == 0,
//             onTap: () => onTap?.call(0),
//           ),
//
//           _NavItem(
//             title: "Violations",
//             icon: Icons.gavel_rounded,
//             isSelected: currentIndex == 1,
//             onTap: () => onTap?.call(1),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _NavItem extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   const _NavItem({
//     required this.title,
//     required this.icon,
//     required this.isSelected,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           margin: const EdgeInsets.all(4),
//           decoration: BoxDecoration(
//             color: isSelected ? AppTheme.primary : Colors.transparent,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: 20,
//                 color: isSelected ? Colors.white : Colors.grey.shade700,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 title,
//                 style: TextStyle(
//                   color: isSelected ? Colors.white : Colors.grey.shade700,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }