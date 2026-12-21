import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/widgets/app_section_header.dart';
import 'package:tutor_board/widgets/session_card.dart';

class TutorDashboardScreen extends StatelessWidget {
  const TutorDashboardScreen({
    super.key,
    required this.tutor,
    required this.sessions,
    required this.onRequests,
    required this.onAvailability,
    required this.onListing,
    required this.onNotifications,
  });

  final Tutor? tutor;
  final List<TutoringSession> sessions;
  final VoidCallback onRequests;
  final VoidCallback onAvailability;
  final VoidCallback onListing;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final pending = sessions.where((s) => s.status == 'pending').length;
    final confirmed = sessions.where((s) => s.status == 'confirmed').length;
    final completed = sessions.where((s) => s.status == 'completed').length;
    final upcoming = sessions.where((s) => s.status == 'confirmed').toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return Scaffold(
      appBar: AppBar(title: const Text('Tutor dashboard'), actions: [IconButton(onPressed: onNotifications, icon: const Icon(Icons.notifications_none))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.violet, AppColors.violet2]), borderRadius: BorderRadius.circular(18)),
          child: Row(children: [
            const CircleAvatar(backgroundColor: Colors.white24, foregroundColor: Colors.white, child: Icon(Icons.school_outlined)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Tutor mode', style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text(tutor?.name ?? 'Create your tutor listing', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
            ])),
            IconButton(onPressed: onListing, color: Colors.white, icon: const Icon(Icons.edit_outlined)),
          ]),
        ),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 9,
          children: [
            _StatCard(value: '$pending', label: 'Pending', icon: Icons.inbox_outlined, color: AppColors.amber),
            _StatCard(value: '$confirmed', label: 'Upcoming', icon: Icons.event_available_outlined, color: AppColors.blue),
            _StatCard(value: '$completed', label: 'Completed', icon: Icons.check_circle_outline, color: AppColors.green),
          ],
        ),
        const SizedBox(height: 20),
        AppSectionHeader(title: 'Manage tutoring'),
        const SizedBox(height: 9),
        Row(children: [
          Expanded(child: _ActionTile(icon: Icons.inbox_outlined, label: 'Requests', color: AppColors.violet, onTap: onRequests)),
          const SizedBox(width: 9),
          Expanded(child: _ActionTile(icon: Icons.calendar_month_outlined, label: 'Availability', color: AppColors.blue, onTap: onAvailability)),
          const SizedBox(width: 9),
          Expanded(child: _ActionTile(icon: Icons.badge_outlined, label: 'My listing', color: AppColors.pink, onTap: onListing)),
        ]),
        const SizedBox(height: 20),
        AppSectionHeader(title: 'Next sessions', actionLabel: 'Requests', onAction: onRequests),
        const SizedBox(height: 8),
        if (upcoming.isEmpty)
          const Card(child: Padding(padding: EdgeInsets.all(18), child: Text('No confirmed sessions yet.', style: TextStyle(color: AppColors.muted))))
        else
          for (final session in upcoming.take(3))
            Padding(padding: const EdgeInsets.only(bottom: 10), child: SessionCard(session: session, personLabel: 'Student')),
      ]),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label, required this.icon, required this.color});
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(icon, color: color, size: 20),
    const SizedBox(height: 6),
    Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w800)),
    Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
  ])));
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.label, required this.color, required this.onTap});
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(14),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 7),
      decoration: BoxDecoration(color: color.withValues(alpha: .09), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withValues(alpha: .18))),
      child: Column(children: [Icon(icon, color: color), const SizedBox(height: 7), Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600))]),
    ),
  );
}
