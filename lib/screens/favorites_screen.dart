import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';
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

    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Tutors')),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'No favourites yet.\nTap the star on a tutor to add one.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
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
