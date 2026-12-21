import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/widgets/app_section_header.dart';
import 'package:tutor_board/widgets/tutor_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.userName,
    required this.tutors,
    required this.sessions,
    required this.unreadCount,
    required this.onExplore,
    required this.onOpenTutor,
    required this.onToggleFavorite,
    required this.onOpenSessions,
    required this.onNotifications,
  });

  final String userName;
  final List<Tutor> tutors;
  final List<TutoringSession> sessions;
  final int unreadCount;
  final VoidCallback onExplore;
  final void Function(Tutor) onOpenTutor;
  final Future<void> Function(Tutor) onToggleFavorite;
  final VoidCallback onOpenSessions;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final upcoming = sessions
        .where((s) => s.status == 'confirmed' || s.status == 'pending')
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    // The demo owner's listing is intentionally shown first, matching the
    // approved prototype's Recommended Tutors section.
    final featured = tutors.take(4).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.soft,
                  foregroundColor: AppColors.violet,
                  child: const Text('MA', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hi, $userName', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 2),
                      const Text(
                        'KICT · Gombak Campus',
                        style: TextStyle(color: AppColors.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                _NotificationButton(count: unreadCount, onPressed: onNotifications),
              ],
            ),
            const SizedBox(height: 13),
            Text('Find a tutor', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            _SearchEntry(onTap: onExplore),
            const SizedBox(height: 22),
            AppSectionHeader(
              title: 'Upcoming Session',
              actionLabel: 'See all',
              onAction: onOpenSessions,
            ),
            const SizedBox(height: 9),
            if (upcoming.isNotEmpty)
              _UpcomingSessionCard(session: upcoming.first, onTap: onOpenSessions)
            else
              _NoSessionCard(onExplore: onExplore),
            const SizedBox(height: 22),
            AppSectionHeader(
              title: 'Subjects',
              actionLabel: 'See all',
              onAction: onExplore,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 104,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _SubjectTile(label: 'Computer\nScience', color: AppColors.violet, icon: Icons.computer),
                  _SubjectTile(label: 'Mathematics', color: AppColors.coral, icon: Icons.calculate_outlined),
                  _SubjectTile(label: 'Physics', color: AppColors.blue, icon: Icons.bolt),
                  _SubjectTile(label: 'Information\nTechnology', color: AppColors.pink, icon: Icons.storage),
                  _SubjectTile(label: 'Economics', color: AppColors.amber, icon: Icons.payments_outlined),
                ],
              ),
            ),
            const SizedBox(height: 20),
            AppSectionHeader(
              title: 'Recommended Tutors',
              actionLabel: 'Explore',
              onAction: onExplore,
            ),
            const SizedBox(height: 9),
            for (final tutor in featured)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TutorCard(
                  tutor: tutor,
                  onTap: () => onOpenTutor(tutor),
                  onToggleFavorite: () => onToggleFavorite(tutor),
                  compact: true,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 48,
            padding: const EdgeInsets.only(left: 13, right: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.muted, size: 21),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Search course or tutor...',
                    style: TextStyle(color: AppColors.muted, fontSize: 12.5),
                  ),
                ),
                FilledButton(
                  onPressed: onTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.violet,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(68, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
                  ),
                  child: const Text('Search', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ),
      );
}

class _UpcomingSessionCard extends StatelessWidget {
  const _UpcomingSessionCard({required this.session, required this.onTap});
  final TutoringSession session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = session.dateTime;
    final dayNames = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final monthNames = const ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final dateText = '${dayNames[date.weekday - 1]}, ${date.day} ${monthNames[date.month - 1]}';
    final startText = TimeOfDay.fromDateTime(date).format(context);
    final endText = TimeOfDay.fromDateTime(date.add(Duration(minutes: session.durationMinutes))).format(context);
    final mode = session.teachingMode.toLowerCase().contains('online') ? 'Online' : 'In-Person';

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.violet, AppColors.violet2],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.violet.withValues(alpha: .20), blurRadius: 16, offset: const Offset(0, 7))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Expanded(child: Text('Upcoming Session', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: .18), borderRadius: BorderRadius.circular(20)),
              child: Text(mode, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 9),
          Text('${session.subjectCode} · ${session.tutorName}',
              maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 9),
          Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.white),
            const SizedBox(width: 6),
            Expanded(child: Text('$dateText · $startText – $endText', style: const TextStyle(color: Colors.white, fontSize: 11.5))),
          ]),
          const SizedBox(height: 7),
          Row(children: [
            const Icon(Icons.location_on_outlined, size: 14, color: Colors.white),
            const SizedBox(width: 6),
            Expanded(child: Text(session.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 11.5))),
            const SizedBox(width: 8),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.violet,
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text('View details', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
            ),
          ]),
        ],
      ),
    );
  }
}

class _NoSessionCard extends StatelessWidget {
  const _NoSessionCard({required this.onExplore});
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(colors: [AppColors.violet, AppColors.violet2]),
        ),
        child: Row(children: [
          const Icon(Icons.event_available, color: Colors.white, size: 26),
          const SizedBox(width: 12),
          const Expanded(child: Text('No sessions booked yet. Find a tutor to get started.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 12))),
          TextButton(onPressed: onExplore, child: const Text('Explore', style: TextStyle(color: Colors.white))),
        ]),
      );
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count, required this.onPressed});
  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Stack(children: [
        IconButton(
          onPressed: onPressed,
          style: IconButton.styleFrom(backgroundColor: Colors.white, side: const BorderSide(color: AppColors.border)),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 5,
            child: Container(
              width: 17,
              height: 17,
              decoration: const BoxDecoration(color: AppColors.coral, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Text(count > 9 ? '9+' : '$count', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
            ),
          ),
      ]);
}

class _SubjectTile extends StatelessWidget {
  const _SubjectTile({required this.label, required this.color, required this.icon});
  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        width: 104,
        margin: const EdgeInsets.only(right: 9),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [BoxShadow(color: color.withValues(alpha: .06), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: color.withValues(alpha: .11), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 19, color: color),
            ),
            const Spacer(),
            Text(label, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.ink, fontSize: 10.5, fontWeight: FontWeight.w600)),
          ],
        ),
      );
}
