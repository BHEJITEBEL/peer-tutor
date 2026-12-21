import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/widgets/status_badge.dart';

class SessionCard extends StatelessWidget {
  const SessionCard({
    super.key,
    required this.session,
    required this.personLabel,
    this.onTap,
    this.trailing,
  });

  final TutoringSession session;
  final String personLabel;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final date = session.dateTime;
    final dateLabel = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    final timeLabel = TimeOfDay.fromDateTime(date).format(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Text(session.subjectCode, style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w700))),
                StatusBadge(status: session.status),
              ]),
              const SizedBox(height: 7),
              Text(session.topic, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('$personLabel: ${personLabel == 'Tutor' ? session.tutorName : session.studentName}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 10),
              Wrap(spacing: 14, runSpacing: 7, children: [
                _Meta(icon: Icons.calendar_today_outlined, text: dateLabel),
                _Meta(icon: Icons.schedule_outlined, text: '$timeLabel · ${session.durationMinutes} min'),
                _Meta(icon: Icons.location_on_outlined, text: session.teachingMode),
              ]),
              const SizedBox(height: 10),
              Text('Estimated: RM${session.estimatedCost.toStringAsFixed(2)}',
                  style: const TextStyle(color: AppColors.ink, fontWeight: FontWeight.w600, fontSize: 12)),
              if (trailing != null) ...[
                const SizedBox(height: 6),
                Align(alignment: Alignment.centerRight, child: trailing!),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 14, color: AppColors.muted),
    const SizedBox(width: 4),
    Text(text, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
  ]);
}
