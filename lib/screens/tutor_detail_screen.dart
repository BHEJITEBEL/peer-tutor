import 'package:flutter/material.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/screens/tutor_form_screen.dart';
import 'package:tutor_board/theme/app_theme.dart';

/// Screen 2: all details of one tutor, with Edit and Delete.
/// The tutor comes IN through the constructor (Week 6), and changes go
/// back to the shell through the three callback functions.
class TutorDetailScreen extends StatefulWidget {
  const TutorDetailScreen({
    super.key,
    required this.tutor,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggleFavorite,
  });

  final Tutor tutor;
  final Future<void> Function(Tutor) onUpdate;
  final Future<void> Function(Tutor) onDelete;
  final Future<Tutor> Function(Tutor) onToggleFavorite;

  @override
  State<TutorDetailScreen> createState() => _TutorDetailScreenState();
}

class _TutorDetailScreenState extends State<TutorDetailScreen> {
  late Tutor _tutor = widget.tutor; // the version shown on this screen

  Future<void> _edit() async {
    final updated = await Navigator.push<Tutor>(
      context,
      MaterialPageRoute(builder: (_) => TutorFormScreen(tutor: _tutor)),
    );
    if (updated == null) return; // back = cancelled
    await widget.onUpdate(updated);
    setState(() => _tutor = updated);
  }

  /// Delete with a confirm dialog (Week 5 popup, answer comes back as a bool).
  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.delete_outline_rounded,
          color: Theme.of(context).colorScheme.error,
        ),
        title: const Text('Delete tutor?'),
        content: Text('Remove ${_tutor.name} from the board?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
              minimumSize: const Size(96, 44),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.onDelete(_tutor);
    if (mounted) Navigator.pop(context); // back to the list
  }

  Future<void> _toggleFavorite() async {
    final updated = await widget.onToggleFavorite(_tutor);
    setState(() => _tutor = updated);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_tutor.subjectCode),
        actions: [
          IconButton(
            tooltip: 'Favourite',
            icon: Icon(
              _tutor.isFavorite
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
              size: 28,
              color: _tutor.isFavorite ? AppTheme.favorite : null,
            ),
            onPressed: _toggleFavorite,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // ---------- Header ----------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: headerGradient(colors),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: colors.onPrimary.withValues(alpha: 0.2),
                  child: Text(
                    initialsOf(_tutor.name),
                    style: text.titleLarge?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _tutor.name,
                        style: text.headlineSmall?.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.onPrimary.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'RM${_tutor.ratePerHour.toStringAsFixed(0)} / hour',
                          style: text.labelLarge?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ---------- Details ----------
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  _infoRow(
                    Icons.menu_book_rounded,
                    'Subject',
                    '${_tutor.subjectCode} · ${_tutor.subjectName.isEmpty ? '-' : _tutor.subjectName}',
                  ),
                  const Divider(indent: 72),
                  _infoRow(
                    Icons.payments_rounded,
                    'Rate',
                    'RM${_tutor.ratePerHour.toStringAsFixed(2)} per hour',
                  ),
                  const Divider(indent: 72),
                  _infoRow(
                    Icons.contact_phone_rounded,
                    'Contact',
                    _tutor.contact,
                  ),
                  const Divider(indent: 72),
                  _infoRow(
                    Icons.calendar_month_rounded,
                    'Available',
                    _tutor.availableDays.isEmpty ? '-' : _tutor.availableDays,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ---------- Actions ----------
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _edit,
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('Edit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.error,
                    foregroundColor: colors.onError,
                  ),
                  onPressed: _confirmDelete,
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Delete'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 22, color: colors.onPrimaryContainer),
      ),
      title: Text(
        label,
        style: text.labelLarge?.copyWith(color: colors.onSurfaceVariant),
      ),
      subtitle: Text(
        value,
        style: text.bodyLarge?.copyWith(
          color: colors.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
