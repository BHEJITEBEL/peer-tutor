import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/theme/app_theme.dart';

/// Custom widget reused on the Tutors tab and the Favourites tab.
class TutorCard extends StatelessWidget {
  final Tutor tutor;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  const TutorCard({
    super.key,
    required this.tutor,
    required this.onTap,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: avatarColorFor(tutor.name, colors),
                child: Text(
                  initialsOf(tutor.name),
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _CodeRatePill(tutor: tutor),
                        if (tutor.subjectName.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tutor.subjectName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip:
                    tutor.isFavorite ? 'Remove favourite' : 'Add favourite',
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Icon(
                    tutor.isFavorite
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    key: ValueKey(tutor.isFavorite),
                    size: 28,
                    color: tutor.isFavorite
                        ? AppTheme.favorite
                        : colors.onSurfaceVariant,
                  ),
                ),
                onPressed: onToggleFavorite,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "CSCI 4311 · RM15/h" as one tonal pill (code in bold).
class _CodeRatePill extends StatelessWidget {
  const _CodeRatePill({required this.tutor});

  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelMedium;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text.rich(
        TextSpan(
          style: style?.copyWith(color: colors.onPrimaryContainer),
          children: [
            TextSpan(
              text: tutor.subjectCode,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            TextSpan(
              text: ' · RM${tutor.ratePerHour.toStringAsFixed(0)}/h',
            ),
          ],
        ),
      ),
    );
  }
}
