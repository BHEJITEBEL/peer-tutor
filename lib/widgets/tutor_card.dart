import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';

/// Reusable custom widget used on Home, Explore and Saved Tutors.
class TutorCard extends StatelessWidget {
  const TutorCard({
    super.key,
    required this.tutor,
    required this.onTap,
    required this.onToggleFavorite,
    this.compact = false,
  });

  final Tutor tutor;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final bool compact;

  Color get _subjectColor {
    final subject = tutor.subjectCode.toUpperCase();
    if (subject.startsWith('MATH')) return AppColors.coral;
    if (subject.startsWith('PHYS')) return AppColors.blue;
    if (subject.startsWith('INFO')) return AppColors.pink;
    if (subject.startsWith('ECON')) return AppColors.amber;
    if (subject.startsWith('BIOL') || subject.startsWith('CHEM')) return AppColors.teal;
    return AppColors.violet;
  }

  @override
  Widget build(BuildContext context) {
    final accent = _subjectColor;
    final initials = tutor.name.trim().split(RegExp(r'\s+'));
    final avatarText = initials.isEmpty
        ? 'TB'
        : initials.length == 1
            ? initials.first.substring(0, 1).toUpperCase()
            : '${initials.first[0]}${initials.last[0]}'.toUpperCase();

    if (compact) {
      return Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 11, 8, 11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  CircleAvatar(
                    radius: 19,
                    backgroundColor: accent.withValues(alpha: .13),
                    foregroundColor: accent,
                    child: Text(avatarText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tutor.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    const SizedBox(height: 2),
                    Text('${tutor.faculty} · ${tutor.campus}',
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                  ])),
                  IconButton(
                    tooltip: tutor.isFavorite ? 'Remove from saved' : 'Save tutor',
                    onPressed: onToggleFavorite,
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(width: 36, height: 36),
                    icon: Icon(tutor.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: tutor.isFavorite ? AppColors.coral : AppColors.muted, size: 20),
                  ),
                ]),
                const SizedBox(height: 9),
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: accent.withValues(alpha: .10), borderRadius: BorderRadius.circular(7)),
                    child: Text(tutor.subjectCode, style: TextStyle(color: accent, fontSize: 10, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(7)),
                    child: Text(tutor.teachingMode, style: const TextStyle(color: AppColors.muted, fontSize: 10)),
                  ),
                  const Spacer(),
                  const Icon(Icons.star_rounded, color: AppColors.gold, size: 15),
                  const SizedBox(width: 2),
                  Text('${tutor.rating.toStringAsFixed(1)} (${tutor.reviewCount})',
                      style: const TextStyle(color: AppColors.ink, fontSize: 10.5, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 8),
                  Text('RM${tutor.ratePerHour.toStringAsFixed(0)}/hr',
                      style: const TextStyle(color: AppColors.violet, fontSize: 11.5, fontWeight: FontWeight.w700)),
                ]),
              ],
            ),
          ),
        ),
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(compact ? 12 : 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: compact ? 19 : 22,
                    backgroundColor: accent.withValues(alpha: 0.12),
                    foregroundColor: accent,
                    child: Text(avatarText, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tutor.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        const SizedBox(height: 2),
                        Text('${tutor.faculty} · ${tutor.campus}',
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: tutor.isFavorite ? 'Remove from saved' : 'Save tutor',
                    onPressed: onToggleFavorite,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      tutor.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: tutor.isFavorite ? AppColors.coral : AppColors.muted,
                      size: 21,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(color: accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(8)),
                    child: Text(tutor.subjectCode, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(8)),
                    child: Text(tutor.teachingMode, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(tutor.subjectName, maxLines: compact ? 1 : 2, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: AppColors.ink, fontWeight: FontWeight.w500)),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.schedule_rounded, size: 15, color: AppColors.muted),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(tutor.availableDays, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                  ),
                  Text('RM${tutor.ratePerHour.toStringAsFixed(0)}/hr',
                      style: const TextStyle(color: AppColors.violet, fontSize: 13, fontWeight: FontWeight.w700)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
