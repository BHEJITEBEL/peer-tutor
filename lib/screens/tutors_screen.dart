import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/widgets/empty_state.dart';
import 'package:tutor_board/widgets/tutor_card.dart';

/// Main tutor directory. Includes the assignment's search/filter and E4
/// swipe-to-delete with an Undo SnackBar.
class TutorsScreen extends StatefulWidget {
  const TutorsScreen({
    super.key,
    required this.tutors,
    required this.onTapTutor,
    required this.onToggleFavorite,
    required this.onAdd,
    required this.onDelete,
    required this.onUndoDelete,
  });

  final List<Tutor> tutors;
  final void Function(Tutor) onTapTutor;
  final Future<void> Function(Tutor) onToggleFavorite;
  final VoidCallback onAdd;
  final Future<void> Function(Tutor) onDelete;
  final Future<void> Function(Tutor) onUndoDelete;

  @override
  State<TutorsScreen> createState() => _TutorsScreenState();
}

class _TutorsScreenState extends State<TutorsScreen> {
  String _query = '';
  String? _selectedCode;

  List<String> get _subjectCodes {
    final codes = widget.tutors.map((t) => t.subjectCode).toSet().toList()..sort();
    return codes;
  }

  List<Tutor> get _visibleTutors {
    final query = _query.trim().toLowerCase();
    return widget.tutors.where((tutor) {
      final matchesCode = _selectedCode == null || tutor.subjectCode == _selectedCode;
      final matchesQuery = query.isEmpty ||
          tutor.name.toLowerCase().contains(query) ||
          tutor.subjectName.toLowerCase().contains(query) ||
          tutor.subjectCode.toLowerCase().contains(query) ||
          tutor.faculty.toLowerCase().contains(query);
      return matchesCode && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final codes = _subjectCodes;
    if (_selectedCode != null && !codes.contains(_selectedCode)) _selectedCode = null;
    final visible = _visibleTutors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore tutors'),
        actions: [
          IconButton(onPressed: widget.onAdd, tooltip: 'Add tutor listing', icon: const Icon(Icons.add_circle_outline)),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onAdd,
        icon: const Icon(Icons.add),
        label: const Text('Add tutor'),
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: const InputDecoration(
              hintText: 'Search name, subject or course code',
              prefixIcon: Icon(Icons.search),
              suffixIcon: Icon(Icons.tune, color: AppColors.violet),
            ),
          ),
        ),
        SizedBox(
          height: 43,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _filterChip('All subjects', null),
              for (final code in codes) _filterChip(code, code),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(children: [
            Text('${visible.length} tutors', style: const TextStyle(color: AppColors.muted, fontSize: 12, fontWeight: FontWeight.w600)),
            const Spacer(),
            const Icon(Icons.swipe_left_rounded, size: 15, color: AppColors.muted),
            const SizedBox(width: 4),
            const Text('Swipe a listing to remove', style: TextStyle(color: AppColors.muted, fontSize: 11)),
          ]),
        ),
        Expanded(
          child: visible.isEmpty
              ? EmptyState(
                  icon: Icons.search_off,
                  title: widget.tutors.isEmpty ? 'No tutor listings yet' : 'No tutors found',
                  message: widget.tutors.isEmpty
                      ? 'Add a tutor listing to get started.'
                      : 'Try another name or course code, or clear the selected filter.',
                  actionLabel: widget.tutors.isEmpty ? 'Add tutor' : 'Clear filters',
                  onAction: widget.tutors.isEmpty
                      ? widget.onAdd
                      : () => setState(() { _query = ''; _selectedCode = null; }),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
                  itemCount: visible.length,
                  itemBuilder: (context, index) {
                    final tutor = visible[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Dismissible(
                        key: ValueKey(tutor.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 22),
                          decoration: BoxDecoration(color: const Color(0xFFFCE8E9), borderRadius: BorderRadius.circular(16)),
                          child: const Icon(Icons.delete_outline, color: AppColors.coral, size: 27),
                        ),
                        confirmDismiss: (_) async {
                          if (tutor.isOwnListing) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Edit or pause your own listing from My Listing.')),
                            );
                            return false;
                          }
                          return true;
                        },
                        onDismissed: (_) async {
                          await widget.onDelete(tutor);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${tutor.name} removed from the board'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () => widget.onUndoDelete(tutor),
                              ),
                              duration: const Duration(seconds: 5),
                            ),
                          );
                        },
                        child: TutorCard(
                          tutor: tutor,
                          onTap: () => widget.onTapTutor(tutor),
                          onToggleFavorite: () => widget.onToggleFavorite(tutor),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }

  Widget _filterChip(String label, String? code) => Padding(
        padding: const EdgeInsets.only(right: 7),
        child: ChoiceChip(
          label: Text(label),
          selected: _selectedCode == code,
          onSelected: (_) => setState(() => _selectedCode = code),
        ),
      );
}
