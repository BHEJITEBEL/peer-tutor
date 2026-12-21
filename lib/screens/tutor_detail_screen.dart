import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/screens/tutor_form_screen.dart';

class TutorDetailScreen extends StatefulWidget {
  const TutorDetailScreen({
    super.key,
    required this.tutor,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggleFavorite,
    required this.onRequestSession,
  });

  final Tutor tutor;
  final Future<void> Function(Tutor) onUpdate;
  final Future<void> Function(Tutor) onDelete;
  final Future<Tutor> Function(Tutor) onToggleFavorite;
  final Future<void> Function(Tutor) onRequestSession;

  @override
  State<TutorDetailScreen> createState() => _TutorDetailScreenState();
}

class _TutorDetailScreenState extends State<TutorDetailScreen> {
  late Tutor _tutor = widget.tutor;

  Future<void> _edit() async {
    final updated = await Navigator.push<Tutor>(
      context,
      MaterialPageRoute(builder: (_) => TutorFormScreen(tutor: _tutor)),
    );
    if (updated == null || !mounted) return;
    await widget.onUpdate(updated);
    if (mounted) setState(() => _tutor = updated);
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline, color: AppColors.coral),
        title: const Text('Delete tutor listing?'),
        content: Text('Remove ${_tutor.name} from TutorBoard? This cannot be undone from this screen.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Keep listing')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.coral),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.onDelete(_tutor);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _favorite() async {
    final updated = await widget.onToggleFavorite(_tutor);
    if (mounted) setState(() => _tutor = updated);
  }

  @override
  Widget build(BuildContext context) {
    final initials = _tutor.name.trim().split(RegExp(r'\s+'));
    final avatar = initials.isEmpty ? 'T' : (initials.length > 1 ? '${initials.first[0]}${initials.last[0]}' : initials.first.substring(0, 1));
    return Scaffold(
      appBar: AppBar(
        title: Text(_tutor.subjectCode),
        actions: [
          IconButton(
            tooltip: _tutor.isFavorite ? 'Remove saved tutor' : 'Save tutor',
            onPressed: _favorite,
            icon: Icon(_tutor.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _tutor.isFavorite ? AppColors.coral : AppColors.violet),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(children: [
              CircleAvatar(radius: 36, backgroundColor: AppColors.soft, foregroundColor: AppColors.violet,
                  child: Text(avatar.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20))),
              const SizedBox(height: 12),
              Text(_tutor.name, style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text('${_tutor.faculty} · ${_tutor.year} · ${_tutor.campus} Campus',
                  textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(color: AppColors.soft, borderRadius: BorderRadius.circular(9)),
                child: Text(_tutor.subjectCode, style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w700)),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        _Section(title: 'Subject', child: Text(_tutor.subjectName.isEmpty ? 'Not specified' : _tutor.subjectName)),
        _Section(title: 'About the tutor', child: Text(_tutor.bio.isEmpty ? 'No introduction has been added yet.' : _tutor.bio)),
        _Section(title: 'Session information', child: Column(children: [
          _InfoRow(icon: Icons.payments_outlined, label: 'Rate', value: 'RM${_tutor.ratePerHour.toStringAsFixed(2)} per hour'),
          _InfoRow(icon: Icons.calendar_month_outlined, label: 'Availability', value: _tutor.availableDays.isEmpty ? 'To be arranged' : _tutor.availableDays),
          _InfoRow(icon: Icons.groups_outlined, label: 'Teaching mode', value: _tutor.teachingMode),
          _InfoRow(icon: Icons.school_outlined, label: 'Experience', value: '${_tutor.experienceYears} year(s)'),
          _InfoRow(icon: Icons.location_on_outlined, label: 'Campus', value: '${_tutor.campus} · ${_tutor.faculty}'),
          _InfoRow(icon: Icons.contact_mail_outlined, label: 'Contact', value: _tutor.contact),
        ])),
        const SizedBox(height: 18),
        if (!_tutor.isOwnListing)
          FilledButton.icon(
            onPressed: () => widget.onRequestSession(_tutor),
            icon: const Icon(Icons.event_available),
            label: const Text('Request a session'),
          ),
        OutlinedButton.icon(
          onPressed: _edit,
          icon: const Icon(Icons.edit_outlined),
          label: Text(_tutor.isOwnListing ? 'Edit my listing' : 'Edit tutor record'),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: _delete,
          icon: const Icon(Icons.delete_outline, color: AppColors.coral),
          label: const Text('Delete listing', style: TextStyle(color: AppColors.coral)),
        ),
      ]),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 8),
      Card(child: Padding(padding: const EdgeInsets.all(14), child: SizedBox(width: double.infinity, child: child))),
    ]),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 19, color: AppColors.violet),
      const SizedBox(width: 11),
      SizedBox(width: 95, child: Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 13))),
      Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
    ]),
  );
}
