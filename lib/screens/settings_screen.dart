import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.onAbout});
  final VoidCallback onAbout;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings & help')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('Help & FAQ', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const _Faq(
            question: 'How do I find a tutor?',
            answer: 'Open Explore and search by tutor name, subject name or course code. Use the course-code chips to narrow the list.',
          ),
          const _Faq(
            question: 'How do session requests work?',
            answer: 'Choose a tutor, submit your preferred date and time, and wait for the tutor to accept or decline the request. This prototype stores requests locally.',
          ),
          const _Faq(
            question: 'Are payments processed in this app?',
            answer: 'No. TutorBoard displays an estimated session cost only. No real payment gateway or money transfer is connected.',
          ),
          const _Faq(
            question: 'Is messaging live?',
            answer: 'No. The prototype uses local sample data and simulated notifications. It is not connected to a live chat or university account system.',
          ),
          const SizedBox(height: 18),
          Text('Application', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(child: ListTile(
            leading: const Icon(Icons.info_outline, color: AppColors.violet),
            title: const Text('About TutorBoard'),
            subtitle: const Text('Project details, team members and version'),
            trailing: const Icon(Icons.chevron_right),
            onTap: onAbout,
          )),
          const SizedBox(height: 16),
          const Text('This is an academic demonstration prototype. Use fictional sample data only.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
        ]),
      );
}

class _Faq extends StatelessWidget {
  const _Faq({required this.question, required this.answer});
  final String question;
  final String answer;
  @override
  Widget build(BuildContext context) => Card(
    child: ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 14),
      childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      title: Text(question, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      children: [Text(answer, style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.45))],
    ),
  );
}
