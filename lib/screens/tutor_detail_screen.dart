import 'package:flutter/material.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/screens/tutor_form_screen.dart';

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
        title: const Text('Delete tutor?'),
        content: Text('Remove ${_tutor.name} from the board?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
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
    return Scaffold(
      appBar: AppBar(
        title: Text(_tutor.subjectCode),
        actions: [
          IconButton(
            tooltip: 'Favourite',
            icon: Icon(
              _tutor.isFavorite ? Icons.star : Icons.star_border,
              color: _tutor.isFavorite ? Colors.amber : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(_tutor.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          _infoRow(
            Icons.book,
            'Subject',
            '${_tutor.subjectCode} · ${_tutor.subjectName.isEmpty ? '-' : _tutor.subjectName}',
          ),
          _infoRow(
            Icons.payments,
            'Rate',
            'RM${_tutor.ratePerHour.toStringAsFixed(2)} per hour',
          ),
          _infoRow(Icons.contact_phone, 'Contact', _tutor.contact),
          _infoRow(
            Icons.calendar_month,
            'Available',
            _tutor.availableDays.isEmpty ? '-' : _tutor.availableDays,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _edit,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: _confirmDelete,
                  icon: const Icon(Icons.delete_outline),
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
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
