import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final normalized = status.toLowerCase();
    final Color color;
    final Color background;
    switch (normalized) {
      case 'confirmed':
      case 'accepted':
      case 'completed':
        color = AppColors.green;
        background = const Color(0xFFEAF7EF);
        break;
      case 'declined':
      case 'cancelled':
        color = AppColors.coral;
        background = const Color(0xFFFDF0F1);
        break;
      default:
        color = AppColors.amber;
        background = const Color(0xFFFFF6E7);
    }
    final label = normalized == 'confirmed' ? 'Confirmed' :
        normalized[0].toUpperCase() + normalized.substring(1);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(9)),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}
