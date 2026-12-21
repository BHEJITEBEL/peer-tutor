import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/widgets/empty_state.dart';

class MyListingScreen extends StatelessWidget {
  const MyListingScreen({super.key, required this.tutor, required this.onCreate, required this.onEdit});
  final Tutor? tutor;
  final VoidCallback onCreate;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    if (tutor == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('My tutor listing')),
        body: EmptyState(
          icon: Icons.badge_outlined,
          title: 'You do not have a listing yet',
          message: 'Create a tutor profile so other students can find and request sessions with you.',
          actionLabel: 'Create tutor listing',
          onAction: onCreate,
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('My tutor listing'), actions: [IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const CircleAvatar(radius: 25, backgroundColor: AppColors.soft, foregroundColor: AppColors.violet, child: Icon(Icons.person_outline, size: 27)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tutor!.name, style: Theme.of(context).textTheme.titleLarge),
              Text('${tutor!.faculty} · ${tutor!.campus}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
            ])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: const Color(0xFFEAF7EF), borderRadius: BorderRadius.circular(8)), child: const Text('Active', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w600))),
          ]),
          const SizedBox(height: 18),
          Text(tutor!.subjectCode, style: const TextStyle(color: AppColors.violet, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(tutor!.subjectName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          Text(tutor!.bio.isEmpty ? 'No introduction provided.' : tutor!.bio, style: const TextStyle(color: AppColors.muted, height: 1.45)),
        ]))),
        const SizedBox(height: 14),
        _DataRow(icon: Icons.payments_outlined, label: 'Hourly rate', value: 'RM${tutor!.ratePerHour.toStringAsFixed(2)}'),
        _DataRow(icon: Icons.schedule_outlined, label: 'Availability', value: tutor!.availableDays),
        _DataRow(icon: Icons.groups_outlined, label: 'Teaching method', value: tutor!.teachingMode),
        _DataRow(icon: Icons.contact_mail_outlined, label: 'Contact', value: tutor!.contact),
        const SizedBox(height: 16),
        FilledButton.icon(onPressed: onEdit, icon: const Icon(Icons.edit_outlined), label: const Text('Edit listing')),
      ]),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    leading: Icon(icon, color: AppColors.violet),
    title: Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
    subtitle: Text(value, style: const TextStyle(color: AppColors.ink, fontSize: 14, fontWeight: FontWeight.w600)),
  ));
}
