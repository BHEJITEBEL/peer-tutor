import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';

/// One form supports both Add and Edit. Validators protect the assignment's
/// required fields and normalize course codes before saving.
class TutorFormScreen extends StatefulWidget {
  const TutorFormScreen({super.key, this.tutor, this.isOwnListing = false});
  final Tutor? tutor;
  final bool isOwnListing;

  @override
  State<TutorFormScreen> createState() => _TutorFormScreenState();
}

class _TutorFormScreenState extends State<TutorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.tutor?.name ?? (widget.isOwnListing ? 'mo AMan' : ''));
  late final _code = TextEditingController(text: widget.tutor?.subjectCode ?? '');
  late final _subject = TextEditingController(text: widget.tutor?.subjectName ?? '');
  late final _rate = TextEditingController(text: widget.tutor?.ratePerHour.toStringAsFixed(0) ?? '15');
  late final _contact = TextEditingController(text: widget.tutor?.contact ?? '');
  late final _days = TextEditingController(text: widget.tutor?.availableDays ?? '');
  late final _bio = TextEditingController(text: widget.tutor?.bio ?? '');
  late final _faculty = TextEditingController(text: widget.tutor?.faculty ?? 'KICT');
  late final _campus = TextEditingController(text: widget.tutor?.campus ?? 'Gombak');
  String _mode = 'Both';
  String _year = 'Year 3';
  bool get _editing => widget.tutor != null;

  @override
  void initState() {
    super.initState();
    _mode = widget.tutor?.teachingMode ?? 'Both';
    _year = widget.tutor?.year ?? 'Year 3';
  }

  @override
  void dispose() {
    for (final controller in [_name, _code, _subject, _rate, _contact, _days, _bio, _faculty, _campus]) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _required(String? value, String label) =>
      value == null || value.trim().isEmpty ? '$label is required.' : null;

  String? _validateCode(String? value) {
    final text = value?.trim().toUpperCase() ?? '';
    if (text.isEmpty) return 'Subject code is required.';
    if (!RegExp(r'^[A-Z]{4}\s?\d{4}$').hasMatch(text)) {
      return 'Use 4 letters and 4 digits, e.g. CSCI 4311.';
    }
    return null;
  }

  String? _validateRate(String? value) {
    final rate = double.tryParse(value?.trim() ?? '');
    if (rate == null || rate <= 0) return 'Enter a rate greater than RM0.';
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final compactCode = _code.text.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    final tutor = Tutor(
      id: widget.tutor?.id ?? 't_${DateTime.now().microsecondsSinceEpoch}',
      name: _name.text.trim(),
      subjectCode: '${compactCode.substring(0, 4)} ${compactCode.substring(4)}',
      subjectName: _subject.text.trim(),
      ratePerHour: double.parse(_rate.text.trim()),
      contact: _contact.text.trim(),
      availableDays: _days.text.trim(),
      isFavorite: widget.tutor?.isFavorite ?? false,
      faculty: _faculty.text.trim().isEmpty ? 'KICT' : _faculty.text.trim(),
      year: _year,
      campus: _campus.text.trim().isEmpty ? 'Gombak' : _campus.text.trim(),
      bio: _bio.text.trim(),
      teachingMode: _mode,
      experienceYears: widget.tutor?.experienceYears ?? 1,
      isOwnListing: widget.isOwnListing || (widget.tutor?.isOwnListing ?? false),
    );
    Navigator.pop(context, tutor);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(_editing ? 'Edit tutor listing' : 'Add tutor listing')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Text('Tutor information', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              _field(_name, 'Full name *', validator: (v) => _required(v, 'Name'), icon: Icons.person_outline),
              _field(_code, 'Subject code * (e.g. CSCI 4311)', validator: _validateCode, icon: Icons.menu_book_outlined),
              _field(_subject, 'Subject name *', validator: (v) => _required(v, 'Subject name'), icon: Icons.book_outlined),
              _field(_rate, 'Hourly rate (RM) *', validator: _validateRate,
                  keyboard: const TextInputType.numberWithOptions(decimal: true), icon: Icons.payments_outlined),
              _field(_contact, 'Contact email or phone *', validator: (v) => _required(v, 'Contact'), icon: Icons.contact_mail_outlined),
              const SizedBox(height: 8),
              Text('Academic profile', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              _field(_faculty, 'Faculty / Kulliyyah', icon: Icons.school_outlined),
              _field(_campus, 'Campus', icon: Icons.location_on_outlined),
              DropdownButtonFormField<String>(
                initialValue: _year,
                decoration: const InputDecoration(labelText: 'Study year', prefixIcon: Icon(Icons.calendar_month_outlined)),
                items: ['Year 1', 'Year 2', 'Year 3', 'Year 4', 'Postgraduate']
                    .map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                onChanged: (value) => setState(() => _year = value ?? _year),
              ),
              const SizedBox(height: 12),
              Text('Teaching details', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _mode,
                decoration: const InputDecoration(labelText: 'Teaching method', prefixIcon: Icon(Icons.groups_outlined)),
                items: ['Online', 'Face-to-face', 'Both']
                    .map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                onChanged: (value) => setState(() => _mode = value ?? _mode),
              ),
              const SizedBox(height: 12),
              _field(_days, 'Availability (e.g. Mon, Wed · evening)', icon: Icons.schedule_outlined),
              _field(_bio, 'Short introduction', icon: Icons.notes, maxLines: 4),
              const SizedBox(height: 16),
              FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: Text(_editing ? 'Save changes' : 'Create listing')),
            ],
          ),
        ),
      );

  Widget _field(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
    IconData? icon,
    int maxLines = 1,
  }) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboard,
          maxLines: maxLines,
          decoration: InputDecoration(labelText: label, prefixIcon: icon == null ? null : Icon(icon)),
        ),
      );
}
