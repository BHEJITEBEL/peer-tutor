import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/widgets/tutor_card.dart';

/// Screen 1: list of tutors with search + subject-code filter (topic twist).
class TutorsScreen extends StatefulWidget {
  final List<Tutor> tutors;
  final void Function(Tutor) onTapTutor;
  final Future<Tutor> Function(Tutor) onToggleFavorite;
  final VoidCallback onAdd;

  const TutorsScreen({
    super.key,
    required this.tutors,
    required this.onTapTutor,
    required this.onToggleFavorite,
    required this.onAdd,
  });

  @override
  State<TutorsScreen> createState() => _TutorsScreenState();
}

class _TutorsScreenState extends State<TutorsScreen> {
  String _query = '';
  String? _selectedCode; // null = "All"

  /// Every distinct subject code, sorted, for the filter chips.
  List<String> get _subjectCodes {
    final codes = widget.tutors.map((t) => t.subjectCode).toSet().toList();
    codes.sort();
    return codes;
  }

  /// The list after applying the search text and the subject-code chip.
  List<Tutor> get _visibleTutors {
    final q = _query.toLowerCase();
    return widget.tutors.where((t) {
      final matchesCode =
          _selectedCode == null || t.subjectCode == _selectedCode;
      final matchesQuery =
          q.isEmpty ||
          t.name.toLowerCase().contains(q) ||
          t.subjectName.toLowerCase().contains(q) ||
          t.subjectCode.toLowerCase().contains(q);
      return matchesCode && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final codes = _subjectCodes;
    // If the selected code no longer exists (e.g. its last tutor was deleted),
    // fall back to "All".
    if (_selectedCode != null && !codes.contains(_selectedCode)) {
      _selectedCode = null;
    }
    final visible = _visibleTutors;

    return Scaffold(
      appBar: AppBar(title: const Text('Peer Tutors')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add tutor',
        onPressed: widget.onAdd,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search name or subject...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _codeChip('All', null),
                for (final code in codes) _codeChip(code, code),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('No tutors match your search.'))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: visible.length,
                    itemBuilder: (context, i) => TutorCard(
                      tutor: visible[i],
                      onTap: () => widget.onTapTutor(visible[i]),
                      onToggleFavorite: () =>
                          widget.onToggleFavorite(visible[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _codeChip(String label, String? code) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _selectedCode == code,
        onSelected: (_) => setState(() => _selectedCode = code),
      ),
    );
  }
}
