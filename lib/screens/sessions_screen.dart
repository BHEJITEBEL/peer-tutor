import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/widgets/empty_state.dart';
import 'package:tutor_board/widgets/session_card.dart';

class SessionsScreen extends StatefulWidget {
  const SessionsScreen({super.key, required this.sessions, required this.onUpdate});
  final List<TutoringSession> sessions;
  final Future<void> Function(TutoringSession) onUpdate;

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final visible = widget.sessions.where((session) {
      switch (_filter) {
        case 'Pending': return session.status == 'pending';
        case 'Upcoming': return session.status == 'confirmed';
        case 'Completed': return session.status == 'completed';
        case 'Cancelled': return session.status == 'cancelled' || session.status == 'declined';
        default: return true;
      }
    }).toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: const Text('My sessions')),
      body: Column(children: [
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            children: [for (final label in ['All', 'Pending', 'Upcoming', 'Completed', 'Cancelled'])
              Padding(
                padding: const EdgeInsets.only(right: 7),
                child: ChoiceChip(label: Text(label), selected: _filter == label, onSelected: (_) => setState(() => _filter = label)),
              ),
            ],
          ),
        ),
        Expanded(
          child: visible.isEmpty
              ? const EmptyState(icon: Icons.event_busy_outlined, title: 'No sessions here', message: 'Your tutoring requests and confirmed sessions will appear here.')
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: visible.length,
                  itemBuilder: (context, index) {
                    final session = visible[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SessionCard(
                        session: session,
                        personLabel: 'Tutor',
                        onTap: () => _showDetails(session),
                        trailing: session.status == 'pending' || session.status == 'confirmed'
                            ? TextButton(
                                onPressed: () => _cancel(session),
                                child: const Text('Cancel', style: TextStyle(color: AppColors.coral)),
                              )
                            : session.status == 'completed' && !session.reviewed
                                ? TextButton(onPressed: () => _review(session), child: const Text('Review'))
                                : const SizedBox.shrink(),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }

  Future<void> _cancel(TutoringSession session) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel session?'),
        content: const Text('The session will be marked as cancelled in this demo.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep session')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Cancel session')),
        ],
      ),
    );
    if (confirmed == true) await widget.onUpdate(session.copyWith(status: 'cancelled'));
  }

  Future<void> _review(TutoringSession session) async {
    int rating = 5;
    final comment = TextEditingController();
    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(builder: (context, setDialogState) => AlertDialog(
        title: const Text('Review session'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('How was your tutoring session?'),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (index) => IconButton(
            onPressed: () => setDialogState(() => rating = index + 1),
            icon: Icon(index < rating ? Icons.star : Icons.star_border, color: AppColors.gold),
          ))),
          TextField(controller: comment, maxLines: 3, decoration: const InputDecoration(hintText: 'Write a short comment (optional)')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Not now')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Submit review')),
        ],
      )),
    );
    comment.dispose();
    if (submitted == true) await widget.onUpdate(session.copyWith(reviewed: true));
  }

  void _showDetails(TutoringSession session) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(session.subjectCode, style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(session.topic, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          _detail('Tutor', session.tutorName),
          _detail('Date', '${session.dateTime.day}/${session.dateTime.month}/${session.dateTime.year}'),
          _detail('Duration', '${session.durationMinutes} minutes'),
          _detail('Method', session.teachingMode),
          _detail('Location', session.location),
          _detail('Status', session.status),
          _detail('Estimated cost', 'RM${session.estimatedCost.toStringAsFixed(2)}'),
          if (session.notes.isNotEmpty) _detail('Notes', session.notes),
        ]),
      ),
    );
  }

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 112, child: Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 13))),
      Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
    ]),
  );
}
