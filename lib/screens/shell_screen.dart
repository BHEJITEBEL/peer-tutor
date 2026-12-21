import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/data/sample_sessions.dart';
import 'package:tutor_board/data/sample_tutors.dart';
import 'package:tutor_board/models/app_notification.dart';
import 'package:tutor_board/models/availability_slot.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';
import 'package:tutor_board/screens/about_screen.dart';
import 'package:tutor_board/screens/availability_screen.dart';
import 'package:tutor_board/screens/favorites_screen.dart';
import 'package:tutor_board/screens/home_screen.dart';
import 'package:tutor_board/screens/my_listing_screen.dart';
import 'package:tutor_board/screens/notifications_screen.dart';
import 'package:tutor_board/screens/profile_screen.dart';
import 'package:tutor_board/screens/request_session_screen.dart';
import 'package:tutor_board/screens/requests_screen.dart';
import 'package:tutor_board/screens/sessions_screen.dart';
import 'package:tutor_board/screens/settings_screen.dart';
import 'package:tutor_board/screens/tutor_dashboard_screen.dart';
import 'package:tutor_board/screens/tutor_detail_screen.dart';
import 'package:tutor_board/screens/tutor_form_screen.dart';
import 'package:tutor_board/screens/tutors_screen.dart';
import 'package:tutor_board/services/tutor_storage.dart';

/// App shell owns the demo data, persistence and navigation for both modes.
/// The original four coursework screens remain accessible from this shell.
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  static const _userName = 'mo AMan';
  final TutorStorage _storage = TutorStorage();

  List<Tutor> _tutors = [];
  List<TutoringSession> _sessions = [];
  List<AvailabilitySlot> _availability = [];
  List<AppNotification> _notifications = [];
  bool _loading = true;
  bool _tutorMode = false;
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final savedTutors = await _storage.load();
    final savedSessions = await _storage.loadSessions();
    final savedAvailability = await _storage.loadAvailability();
    final savedNotifications = await _storage.loadNotifications();

    final tutors = savedTutors ?? List<Tutor>.of(sampleTutors);
    // Migrate the old default demo tutor to the name/details used in the
    // approved prototype. Custom tutor listings are left untouched.
    final oldDemoTutorIndex = tutors.indexWhere(
      (t) => t.id == 't_1' && t.name == 'Aiman Faris',
    );
    if (oldDemoTutorIndex >= 0) {
      tutors[oldDemoTutorIndex] = tutors[oldDemoTutorIndex].copyWith(
        name: 'Hafiz Rahman',
        subjectCode: 'CSC 3102',
        subjectName: 'Design & Analysis of Algorithms',
        ratePerHour: 18,
        teachingMode: 'Both',
        availableDays: 'Tue, Thu · Afternoon',
        rating: 4.9,
        reviewCount: 64,
      );
    }
    // Add the current demo account's tutor profile to older saved datasets.
    if (!tutors.any((t) => t.id == 't_mo_aman')) {
      tutors.insert(0, sampleTutors.first);
    }

    final sessions = savedSessions ?? buildSampleSessions();
    final oldDemoSessionIndex = sessions.indexWhere(
      (session) => session.id == 's_1' &&
          session.tutorId == 't_1' &&
          session.tutorName == 'Aiman Faris' &&
          session.subjectCode == 'CSCI 4311',
    );
    final sessionSeedMigrated = oldDemoSessionIndex >= 0;
    if (sessionSeedMigrated) {
      sessions[oldDemoSessionIndex] = buildSampleSessions().first;
    }

    final now = DateTime.now();
    if (!mounted) return;
    setState(() {
      _tutors = tutors;
      _sessions = sessions;
      _availability = savedAvailability ?? [
        const AvailabilitySlot(id: 'av_1', day: 'Monday', startTime: '14:00', endTime: '16:00'),
        const AvailabilitySlot(id: 'av_2', day: 'Tuesday', startTime: '10:00', endTime: '12:00'),
        const AvailabilitySlot(id: 'av_3', day: 'Wednesday', startTime: '15:00', endTime: '17:00'),
        const AvailabilitySlot(id: 'av_4', day: 'Friday', startTime: '09:00', endTime: '11:00', available: false),
      ];
      _notifications = savedNotifications ?? [
        AppNotification(id: 'n_1', title: 'New session request', message: 'Sofia Adriana requested CSCI 2302 on Tuesday afternoon.', type: 'request', createdAt: now.subtract(const Duration(minutes: 12))),
        AppNotification(id: 'n_2', title: 'Session confirmed', message: 'Hafiz Rahman confirmed your CSC 3102 session.', type: 'accepted', createdAt: now.subtract(const Duration(hours: 2))),
        AppNotification(id: 'n_3', title: 'Upcoming session', message: 'Check the details of your next tutoring session.', type: 'reminder', createdAt: now.subtract(const Duration(days: 1)), read: true),
      ];
      _loading = false;
    });
    if (sessionSeedMigrated) await _saveSessions();
  }

  Tutor? get _ownTutor {
    for (final tutor in _tutors) {
      if (tutor.isOwnListing || tutor.id == 't_mo_aman') return tutor;
    }
    return null;
  }

  Future<void> _saveTutors() => _storage.save(_tutors);
  Future<void> _saveSessions() => _storage.saveSessions(_sessions);
  Future<void> _saveAvailability() => _storage.saveAvailability(_availability);
  Future<void> _saveNotifications() => _storage.saveNotifications(_notifications);

  // ------------------------------ Tutor CRUD ------------------------------

  Future<void> _addTutor(Tutor tutor) async {
    setState(() => _tutors = [..._tutors, tutor]);
    await _saveTutors();
  }

  Future<void> _updateTutor(Tutor updated) async {
    final index = _tutors.indexWhere((t) => t.id == updated.id);
    if (index < 0) return;
    setState(() => _tutors[index] = updated);
    await _saveTutors();
  }

  Future<void> _deleteTutor(Tutor tutor) async {
    setState(() => _tutors.removeWhere((t) => t.id == tutor.id));
    await _saveTutors();
  }

  Future<void> _undoDeleteTutor(Tutor tutor) async {
    if (_tutors.any((t) => t.id == tutor.id)) return;
    setState(() => _tutors.insert(0, tutor));
    await _saveTutors();
  }

  Future<void> _toggleFavorite(Tutor tutor) async {
    await _updateTutor(tutor.copyWith(isFavorite: !tutor.isFavorite));
  }

  Future<void> _openTutorDetail(Tutor tutor) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => TutorDetailScreen(
          tutor: tutor,
          onUpdate: _updateTutor,
          onDelete: _deleteTutor,
          onToggleFavorite: (item) async {
            final updated = item.copyWith(isFavorite: !item.isFavorite);
            await _updateTutor(updated);
            return updated;
          },
          onRequestSession: _requestSession,
        ),
      ),
    );
  }

  Future<Tutor?> _openTutorForm({Tutor? tutor, bool ownListing = false}) async {
    final result = await Navigator.push<Tutor>(
      context,
      MaterialPageRoute(builder: (_) => TutorFormScreen(tutor: tutor, isOwnListing: ownListing)),
    );
    return result;
  }

  Future<void> _addTutorFromForm() async {
    final tutor = await _openTutorForm(ownListing: false);
    if (tutor == null) return;
    await _addTutor(tutor);
  }

  Future<void> _openOwnListingForm() async {
    final current = _ownTutor;
    final result = await _openTutorForm(tutor: current, ownListing: true);
    if (result == null) return;
    if (current == null) {
      await _addTutor(result.copyWith(isOwnListing: true));
    } else {
      await _updateTutor(result.copyWith(isOwnListing: true));
    }
    if (mounted) setState(() { _tutorMode = true; _tab = 0; });
  }

  Future<void> _editOwnListing() async {
    final current = _ownTutor;
    if (current == null) {
      await _openOwnListingForm();
      return;
    }
    final result = await _openTutorForm(tutor: current, ownListing: true);
    if (result != null) await _updateTutor(result.copyWith(isOwnListing: true));
  }

  // ------------------------------- Sessions -------------------------------

  Future<void> _requestSession(Tutor tutor) async {
    final session = await Navigator.push<TutoringSession>(
      context,
      MaterialPageRoute(builder: (_) => RequestSessionScreen(tutor: tutor, studentName: _userName)),
    );
    if (session == null) return;
    setState(() {
      _sessions.insert(0, session);
      _notifications.insert(0, AppNotification(
        id: 'n_${DateTime.now().microsecondsSinceEpoch}',
        title: 'Request sent',
        message: 'Your request for ${session.subjectCode} has been sent to ${session.tutorName}.',
        type: 'request',
        createdAt: DateTime.now(),
      ));
    });
    await _saveSessions();
    await _saveNotifications();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Session request submitted.')));
  }

  Future<void> _updateSession(TutoringSession updated) async {
    final index = _sessions.indexWhere((s) => s.id == updated.id);
    if (index < 0) return;
    setState(() {
      _sessions[index] = updated;
      final title = switch (updated.status) {
        'confirmed' => 'Booking accepted',
        'declined' => 'Request declined',
        'cancelled' => 'Session cancelled',
        'completed' => 'Session completed',
        _ => 'Session updated',
      };
      _notifications.insert(0, AppNotification(
        id: 'n_${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        message: '${updated.subjectCode} · ${updated.studentName} / ${updated.tutorName}',
        type: updated.status == 'confirmed' ? 'accepted' : updated.status,
        createdAt: DateTime.now(),
      ));
    });
    await _saveSessions();
    await _saveNotifications();
  }

  Future<void> _updateAvailability(List<AvailabilitySlot> updated) async {
    setState(() => _availability = updated);
    await _saveAvailability();
  }

  Future<void> _updateNotifications(List<AppNotification> updated) async {
    setState(() => _notifications = updated);
    await _saveNotifications();
  }

  void _openNotifications() {
    Navigator.push<void>(context, MaterialPageRoute(
      builder: (_) => NotificationsScreen(notifications: _notifications, onChanged: _updateNotifications),
    ));
  }

  void _openAbout() {
    Navigator.push<void>(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
  }

  void _openSettings() {
    Navigator.push<void>(context, MaterialPageRoute(builder: (_) => SettingsScreen(onAbout: _openAbout)));
  }

  void _switchMode() {
    if (_tutorMode) {
      setState(() { _tutorMode = false; _tab = 0; });
    } else if (_ownTutor == null) {
      _openOwnListingForm();
    } else {
      setState(() { _tutorMode = true; _tab = 0; });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(backgroundColor: AppColors.background, body: Center(child: CircularProgressIndicator(color: AppColors.violet)));
    }

    final studentSessions = _sessions.where((s) => s.studentName.toLowerCase() == _userName.toLowerCase()).toList();
    final ownId = _ownTutor?.id;
    final tutorSessions = ownId == null ? <TutoringSession>[] : _sessions.where((s) => s.tutorId == ownId && s.status != 'cancelled' && s.status != 'declined').toList();
    final unreadCount = _notifications.where((n) => !n.read).length;

    final studentPages = <Widget>[
      HomeScreen(
        userName: _userName,
        tutors: _tutors,
        sessions: studentSessions,
        unreadCount: unreadCount,
        onExplore: () => setState(() => _tab = 1),
        onOpenTutor: _openTutorDetail,
        onToggleFavorite: _toggleFavorite,
        onOpenSessions: () => setState(() => _tab = 2),
        onNotifications: _openNotifications,
      ),
      TutorsScreen(
        tutors: _tutors,
        onTapTutor: _openTutorDetail,
        onToggleFavorite: _toggleFavorite,
        onAdd: _addTutorFromForm,
        onDelete: _deleteTutor,
        onUndoDelete: _undoDeleteTutor,
      ),
      SessionsScreen(sessions: studentSessions, onUpdate: _updateSession),
      FavoritesScreen(tutors: _tutors, onTapTutor: _openTutorDetail, onToggleFavorite: _toggleFavorite),
      ProfileScreen(
        userName: _userName,
        isTutorMode: false,
        hasTutorListing: _ownTutor != null,
        onSwitchMode: _switchMode,
        onCreateListing: _openOwnListingForm,
        onNotifications: _openNotifications,
        onSettings: _openSettings,
        onAbout: _openAbout,
      ),
    ];

    final tutorPages = <Widget>[
      TutorDashboardScreen(
        tutor: _ownTutor,
        sessions: tutorSessions,
        onRequests: () => setState(() => _tab = 1),
        onAvailability: () => setState(() => _tab = 2),
        onListing: () => setState(() => _tab = 3),
        onNotifications: _openNotifications,
      ),
      RequestsScreen(requests: tutorSessions, onUpdate: _updateSession),
      AvailabilityScreen(slots: _availability, onChanged: _updateAvailability),
      MyListingScreen(tutor: _ownTutor, onCreate: _openOwnListingForm, onEdit: _editOwnListing),
      ProfileScreen(
        userName: _userName,
        isTutorMode: true,
        hasTutorListing: _ownTutor != null,
        onSwitchMode: _switchMode,
        onCreateListing: _openOwnListingForm,
        onNotifications: _openNotifications,
        onSettings: _openSettings,
        onAbout: _openAbout,
      ),
    ];

    final pages = _tutorMode ? tutorPages : studentPages;


    return Scaffold(
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }


Widget _buildBottomNavigationBar() {
final items = _tutorMode
? const [
(label: 'Dashboard', icon: Icons.dashboard_outlined, selected: Icons.dashboard),
(label: 'Requests', icon: Icons.inbox_outlined, selected: Icons.inbox),
(label: 'Availability', icon: Icons.calendar_month_outlined, selected: Icons.calendar_month),
(label: 'Listing', icon: Icons.badge_outlined, selected: Icons.badge),
(label: 'Profile', icon: Icons.person_outline, selected: Icons.person),
]
: const [
(label: 'Home', icon: Icons.home_outlined, selected: Icons.home),
(label: 'Explore', icon: Icons.search, selected: Icons.manage_search),
(label: 'Sessions', icon: Icons.calendar_month_outlined, selected: Icons.calendar_month),
(label: 'Saved', icon: Icons.favorite_border, selected: Icons.favorite),
(label: 'Profile', icon: Icons.person_outline, selected: Icons.person),
];

return SafeArea(
top: false,
child: Container(
margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
padding: const EdgeInsets.all(6),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(30),
border: Border.all(color: AppColors.border),
boxShadow: [
BoxShadow(
color: AppColors.ink.withValues(alpha: 0.09),
blurRadius: 22,
offset: const Offset(0, 7),
),
],
),
child: LayoutBuilder(
builder: (context, constraints) {
final availableWidth = constraints.maxWidth;

// Measure the active label to size the sliding pill.
final activeLabel = items[_tab].label;

final painter = TextPainter(
text: TextSpan(
text: activeLabel,
style: const TextStyle(
fontSize: 11.5,
fontWeight: FontWeight.w700,
fontFamily: 'Poppins',
),
),
textDirection: TextDirection.ltr,
)..layout();

final maxPossible = availableWidth -
(items.length - 1) * 40.0;

final maxActiveWidth = maxPossible < 88
? availableWidth * 0.42
: maxPossible.clamp(88.0, 138.0).toDouble();

final minActiveWidth =
maxActiveWidth < 96 ? maxActiveWidth : 96.0;

final activeWidth = (painter.width + 48)
.clamp(minActiveWidth, maxActiveWidth)
.toDouble();

final inactiveWidth =
(availableWidth - activeWidth) / (items.length - 1);

final widths = List<double>.generate(
items.length,
(index) => index == _tab ? activeWidth : inactiveWidth,
);

// Calculate where the active pill should slide.
double activeLeft = 0;

for (int i = 0; i < _tab; i++) {
activeLeft += widths[i];
}

return SizedBox(
height: 46,
child: Stack(
children: [
// Single animated sliding background pill.
AnimatedPositioned(
duration: const Duration(milliseconds: 320),
curve: Curves.easeInOutCubic,
left: activeLeft,
top: 0,
bottom: 0,
width: activeWidth,
child: Container(
decoration: BoxDecoration(
gradient: const LinearGradient(
begin: Alignment.centerLeft,
end: Alignment.centerRight,
colors: [
AppColors.violet,
AppColors.violet2,
],
),
borderRadius: BorderRadius.circular(24),
boxShadow: [
BoxShadow(
color: AppColors.violet.withValues(alpha: 0.28),
blurRadius: 12,
offset: const Offset(0, 4),
),
],
),
),
),

// Navigation items.
Row(
children: List.generate(items.length, (index) {
final item = items[index];
final selected = index == _tab;

return AnimatedContainer(
duration: const Duration(milliseconds: 320),
curve: Curves.easeInOutCubic,
width: widths[index],
child: Material(
color: Colors.transparent,
child: InkWell(
borderRadius: BorderRadius.circular(24),
onTap: () {
if (_tab != index) {
setState(() => _tab = index);
}
},
child: SizedBox.expand(
child: Center(
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
Icon(
selected ? item.selected : item.icon,
size: 21,
color: selected
? Colors.white
: AppColors.muted,
),
if (selected) ...[
const SizedBox(width: 6),
Flexible(
child: Text(
item.label,
maxLines: 1,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
color: Colors.white,
fontSize: 11.5,
fontWeight: FontWeight.w700,
),
),
),
],
],
),
),
),
),
),
);
}),
),
],
),
);
},
),
),
);
}
} // End of _ShellScreenState
