import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/widgets/empty_state.dart';
import 'package:tutor_board/widgets/session_card.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key, required this.requests, required this.onUpdate});
  final List<TutoringSession> requests;
  final Future<void> Function(TutoringSession) onUpdate;

  @override
  Widget build(BuildContext context) {
    final sorted = requests.toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return Scaffold(
      appBar: AppBar(title: const Text('Session requests')),
      body: sorted.isEmpty
          ? const EmptyState(icon: Icons.inbox_outlined, title: 'No requests yet', message: 'New student requests will appear here.')
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sorted.length,
              itemBuilder: (context, index) {
                final session = sorted[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SessionCard(
                    session: session,
                    personLabel: 'Student',
                    trailing: session.status == 'pending'
                        ? Row(mainAxisSize: MainAxisSize.min, children: [
                            TextButton(onPressed: () => onUpdate(session.copyWith(status: 'declined')), child: const Text('Decline', style: TextStyle(color: AppColors.coral))),
                            FilledButton(onPressed: () => onUpdate(session.copyWith(status: 'confirmed')), child: const Text('Accept')),
                          ])
                        : session.status == 'confirmed'
                            ? TextButton(onPressed: () => onUpdate(session.copyWith(status: 'completed')), child: const Text('Mark completed'))
                            : const SizedBox.shrink(),
                  ),
                );
              },
            ),
    );
  }
}
