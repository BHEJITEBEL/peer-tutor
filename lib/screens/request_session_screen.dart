import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';

class RequestSessionScreen extends StatefulWidget {
  const RequestSessionScreen({super.key, required this.tutor, required this.studentName});
  final Tutor tutor;
  final String studentName;

  @override
  State<RequestSessionScreen> createState() => _RequestSessionScreenState();
}

class _RequestSessionScreenState extends State<RequestSessionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _topic = TextEditingController();
  final _notes = TextEditingController();
  final _location = TextEditingController();
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _time = const TimeOfDay(hour: 14, minute: 0);
  int _duration = 60;
  String _mode = 'Face-to-face';

  @override
  void dispose() {
    _topic.dispose();
    _notes.dispose();
    _location.dispose();
    super.dispose();
  }

  double get _cost => widget.tutor.ratePerHour * _duration / 60;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 180)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final dateTime = DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);
    final session = TutoringSession(
      id: 's_${DateTime.now().microsecondsSinceEpoch}',
      tutorId: widget.tutor.id,
      tutorName: widget.tutor.name,
      studentName: widget.studentName,
      subjectCode: widget.tutor.subjectCode,
      topic: _topic.text.trim(),
      dateTime: dateTime,
      durationMinutes: _duration,
      teachingMode: _mode,
      location: _location.text.trim().isEmpty ? (_mode == 'Online' ? 'To be shared by tutor' : 'To be arranged') : _location.text.trim(),
      status: 'pending',
      estimatedCost: _cost,
      notes: _notes.text.trim(),
    );
    Navigator.pop(context, session);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Request a session')),
        body: Form(
          key: _formKey,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Card(child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [
              const CircleAvatar(backgroundColor: AppColors.soft, foregroundColor: AppColors.violet, child: Icon(Icons.school_outlined)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.tutor.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('${widget.tutor.subjectCode} · ${widget.tutor.subjectName}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ])),
              Text('RM${widget.tutor.ratePerHour.toStringAsFixed(0)}/hr', style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w700)),
            ]))),
            const SizedBox(height: 16),
            TextFormField(
              controller: _topic,
              decoration: const InputDecoration(labelText: 'Topic or learning goal *', prefixIcon: Icon(Icons.menu_book_outlined)),
              validator: (value) => value == null || value.trim().isEmpty ? 'Please describe what you need help with.' : null,
            ),
            const SizedBox(height: 12),
            Card(child: Column(children: [
              ListTile(
                leading: const Icon(Icons.calendar_month_outlined, color: AppColors.violet),
                title: const Text('Date'),
                subtitle: Text('${_date.day}/${_date.month}/${_date.year}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _pickDate,
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.schedule_outlined, color: AppColors.violet),
                title: const Text('Start time'),
                subtitle: Text(_time.format(context)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _pickTime,
              ),
            ])),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: _duration,
              decoration: const InputDecoration(labelText: 'Duration', prefixIcon: Icon(Icons.timelapse)),
              items: const [60, 90, 120].map((m) => DropdownMenuItem(value: m, child: Text('$m minutes'))).toList(),
              onChanged: (value) => setState(() => _duration = value ?? 60),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _mode,
              decoration: const InputDecoration(labelText: 'Teaching method', prefixIcon: Icon(Icons.groups_outlined)),
              items: const ['Online', 'Face-to-face'].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
              onChanged: (value) => setState(() => _mode = value ?? _mode),
            ),
            const SizedBox(height: 12),
            TextFormField(controller: _location, decoration: const InputDecoration(labelText: 'Meeting location / platform', prefixIcon: Icon(Icons.location_on_outlined))),
            const SizedBox(height: 12),
            TextFormField(controller: _notes, maxLines: 3, decoration: const InputDecoration(labelText: 'Message to tutor (optional)', alignLabelWithHint: true)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.soft, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Expanded(child: Text('Estimated session cost', style: TextStyle(fontWeight: FontWeight.w600))),
                Text('RM${_cost.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w800, fontSize: 19)),
              ]),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(onPressed: _submit, icon: const Icon(Icons.send_outlined), label: const Text('Submit request')),
          ]),
        ),
      );
}
