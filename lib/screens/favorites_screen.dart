import 'package:flutter/material.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/widgets/empty_state.dart';
import 'package:tutor_board/widgets/tutor_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.tutors,
    required this.onTapTutor,
    required this.onToggleFavorite,
  });

  final List<Tutor> tutors;
  final void Function(Tutor) onTapTutor;
  final Future<void> Function(Tutor) onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final favorites = tutors.where((t) => t.isFavorite).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Saved tutors')),
      body: favorites.isEmpty
          ? const EmptyState(
              icon: Icons.favorite_border,
              title: 'No saved tutors',
              message: 'Tap the heart on a tutor profile to keep it here for later.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final tutor = favorites[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TutorCard(
                    tutor: tutor,
                    onTap: () => onTapTutor(tutor),
                    onToggleFavorite: () => onToggleFavorite(tutor),
                  ),
                );
              },
            ),
    );
  }
}
