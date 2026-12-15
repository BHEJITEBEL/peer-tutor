import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';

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
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          child: Text(tutor.name.isEmpty ? '?' : tutor.name[0].toUpperCase()),
        ),
        title: Text(
          tutor.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${tutor.subjectCode} · RM${tutor.ratePerHour.toStringAsFixed(0)}/h',
        ),
        trailing: IconButton(
          tooltip: tutor.isFavorite ? 'Remove favourite' : 'Add favourite',
          icon: Icon(
            tutor.isFavorite ? Icons.star : Icons.star_border,
            color: tutor.isFavorite ? Colors.amber : null,
          ),
          onPressed: onToggleFavorite,
        ),
      ),
    );
  }
}
