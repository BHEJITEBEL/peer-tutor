import 'package:flutter/material.dart';

import 'package:tutor_board/models/tutor.dart';

/// Screen 3: one form for both Add (tutor == null) and Edit (tutor given).
/// Pops with the new/updated Tutor when Save passes validation.
class TutorFormScreen extends StatefulWidget {
  final Tutor? tutor;

  const TutorFormScreen({super.key, this.tutor});

  @override
  State<TutorFormScreen> createState() => _TutorFormScreenState();
}

class _TutorFormScreenState extends State<TutorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _nameCtrl = TextEditingController(text: widget.tutor?.name);
  late final _codeCtrl = TextEditingController(text: widget.tutor?.subjectCode);
  late final _subjectCtrl = TextEditingController(
    text: widget.tutor?.subjectName,
  );
  late final _rateCtrl = TextEditingController(
    text: widget.tutor?.ratePerHour.toStringAsFixed(0),
  );
  late final _contactCtrl = TextEditingController(text: widget.tutor?.contact);
  late final _daysCtrl = TextEditingController(
    text: widget.tutor?.availableDays,
  );

  bool get _isEditing => widget.tutor != null;

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _codeCtrl,
      _subjectCtrl,
      _rateCtrl,
      _contactCtrl,
      _daysCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // ---------- Validation rules ----------

  String? _required(String? value, String field) {
    if (value == null || value.trim().isEmpty) return '$field is required';
    return null;
  }

  /// Subject code: 4 letters, optional space, 4 digits (Week 5 pattern).
  String? _validateCode(String? v) {
    final t = v?.trim().toUpperCase() ?? '';
    if (t.isEmpty) return 'Subject code is required';
    if (!RegExp(r'^[A-Z]{4}\s?\d{4}$').hasMatch(t)) {
      return 'Format: 4 letters + 4 digits (e.g. CSCI 4311)';
    }
    return null;
  }

  /// Rate must be a number greater than 0.
  String? _validateRate(String? value) {
    final rate = double.tryParse(value?.trim() ?? '');
    if (rate == null) return 'Rate must be a number';
    if (rate <= 0) return 'Rate must be greater than 0';
    return null;
  }

  /// "csci4311" -> "CSCI 4311" so the filter chips group the same subject.
  String _normaliseCode(String raw) {
    final compact = raw.replaceAll(RegExp(r'\s'), '').toUpperCase();
    return '${compact.substring(0, 4)} ${compact.substring(4)}';
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final tutor = Tutor(
      id: widget.tutor?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      subjectCode: _normaliseCode(_codeCtrl.text.trim()),
      subjectName: _subjectCtrl.text.trim(),
      ratePerHour: double.parse(_rateCtrl.text.trim()),
      contact: _contactCtrl.text.trim(),
      availableDays: _daysCtrl.text.trim(),
      isFavorite: widget.tutor?.isFavorite ?? false,
    );
    Navigator.pop(context, tutor);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Tutor' : 'Add Tutor')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditing
                    ? 'Update the details below.'
                    : 'Offer your help to other students.',
                style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 4),
              Text(
                'Fields marked * are required.',
                style:
                    text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              _sectionLabel('Tutor'),
              _field(
                _nameCtrl,
                'Name *',
                icon: Icons.person_outline_rounded,
                validator: (v) => _required(v, 'Name'),
              ),
              const SizedBox(height: 8),
              _sectionLabel('Subject'),
              _field(
                _codeCtrl,
                'Subject code * (e.g. CSCI 4311)',
                icon: Icons.tag_rounded,
                validator: _validateCode,
              ),
              _field(
                _subjectCtrl,
                'Subject name',
                icon: Icons.menu_book_outlined,
              ),
              _field(
                _rateCtrl,
                'Rate per hour (RM) *',
                icon: Icons.payments_outlined,
                validator: _validateRate,
                keyboard: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              _sectionLabel('Contact & availability'),
              _field(
                _contactCtrl,
                'Contact (phone or email) *',
                icon: Icons.contact_phone_outlined,
                validator: (v) => _required(v, 'Contact'),
              ),
              _field(
                _daysCtrl,
                'Available days (e.g. Mon, Wed evening)',
                icon: Icons.calendar_month_outlined,
              ),
            ],
          ),
        ),
      ),
      // Save stays visible at the bottom while the form scrolls.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Save'),
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    IconData? icon,
    String? Function(String?)? validator,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboard,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon == null ? null : Icon(icon),
        ),
      ),
    );
  }
}
