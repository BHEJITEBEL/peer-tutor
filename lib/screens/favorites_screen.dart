import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/theme/app_theme.dart';
import 'package:tutor_board/widgets/tutor_card.dart';

/// Extension E1: shows only the starred tutors (reuses TutorCard).
class FavoritesScreen extends StatelessWidget {
  final List<Tutor> tutors;
  final void Function(Tutor) onTapTutor;
  final Future<Tutor> Function(Tutor) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.tutors,
    required this.onTapTutor,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final favorites = tutors.where((t) => t.isFavorite).toList();
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Tutors')),
      body: favorites.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: colors.tertiaryContainer,
                      child: const Icon(
                        Icons.star_outline_rounded,
                        size: 44,
                        color: AppTheme.favorite,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('No favourites yet', style: text.titleMedium),
                    const SizedBox(height: 6),
                    Text(
                      'Tap the star on a tutor to add one.',
                      textAlign: TextAlign.center,
                      style: text.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(top: 4, bottom: 24),
              itemCount: favorites.length,
              itemBuilder: (context, i) => TutorCard(
                tutor: favorites[i],
                onTap: () => onTapTutor(favorites[i]),
                onToggleFavorite: () => onToggleFavorite(favorites[i]),
              ),
            ),
    );
  }
}
