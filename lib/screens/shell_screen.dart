import 'package:flutter/material.dart';
import 'package:tutor_board/data/sample_tutors.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/screens/about_screen.dart';
import 'package:tutor_board/screens/favorites_screen.dart';
import 'package:tutor_board/screens/tutor_detail_screen.dart';
import 'package:tutor_board/screens/tutor_form_screen.dart';
import 'package:tutor_board/screens/tutors_screen.dart';
import 'package:tutor_board/services/tutor_storage.dart';

/// Bottom tabs (Week 6 shell). This screen OWNS the list of tutors:
/// every add / edit / delete / star happens here and is saved right away.
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  final _storage = TutorStorage();
  List<Tutor> _tutors = [];
  bool _loading = true;
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _loadTutors();
  }

  // ---------- Data survives a restart (core item 4) ----------

  Future<void> _loadTutors() async {
    final saved = await _storage.load();
    setState(() {
      // First run: nothing saved yet -> start from the sample data.
      _tutors = saved ?? List.of(sampleTutors);
      _loading = false;
    });
  }

  Future<void> _save() => _storage.save(_tutors);

  // ---------- CRUD (core item 3) ----------

  Future<void> _addTutor(Tutor tutor) async {
    setState(() => _tutors.add(tutor));
    await _save();
  }

  Future<void> _updateTutor(Tutor updated) async {
    final index = _tutors.indexWhere((t) => t.id == updated.id);
    if (index == -1) return;
    setState(() => _tutors[index] = updated);
    await _save();
  }

  Future<void> _deleteTutor(Tutor tutor) async {
    setState(() => _tutors.removeWhere((t) => t.id == tutor.id));
    await _save();
  }

  /// Extension E1: flip the star and return the new copy.
  Future<Tutor> _toggleFavorite(Tutor tutor) async {
    final updated = tutor.copyWith(isFavorite: !tutor.isFavorite);
    await _updateTutor(updated);
    return updated;
  }

  // ---------- Navigation ----------

  Future<void> _openAddForm() async {
    final newTutor = await Navigator.push<Tutor>(
      context,
      MaterialPageRoute(builder: (_) => const TutorFormScreen()),
    );
    if (newTutor != null) await _addTutor(newTutor);
  }

  void _openDetail(Tutor tutor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TutorDetailScreen(
          tutor: tutor,
          onUpdate: _updateTutor,
          onDelete: _deleteTutor,
          onToggleFavorite: _toggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          TutorsScreen(
            tutors: _tutors,
            onTapTutor: _openDetail,
            onToggleFavorite: _toggleFavorite,
            onAdd: _openAddForm,
          ),
          FavoritesScreen(
            tutors: _tutors,
            onTapTutor: _openDetail,
            onToggleFavorite: _toggleFavorite,
          ),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Tutors',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_outline),
            selectedIcon: Icon(Icons.star),
            label: 'Favourites',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
