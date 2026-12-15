import 'package:flutter/material.dart';

/// Screen 4: app info and team names.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // TODO(team): replace with your real names and matric numbers.
  static const _team = [
    ('[Member 1 name]', '[Matric no.]'),
    ('[Member 2 name]', '[Matric no.]'),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.school, size: 72),
          const SizedBox(height: 8),
          Text(
            'TutorBoard',
            textAlign: TextAlign.center,
            style: text.headlineMedium,
          ),
          const Text('Version 1.0.0', textAlign: TextAlign.center),
          const SizedBox(height: 16),
          const Text(
            'A peer tutor board where students offering to tutor are listed '
            'with their subject, rate and availability. Filter by subject code '
            'to find help for your course.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text('Team', style: text.titleMedium),
          for (final (name, matric) in _team)
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(name),
              subtitle: Text(matric),
            ),
          const ListTile(
            leading: Icon(Icons.class_),
            title: Text('CSCI 4311 Mobile Application Development'),
            subtitle: Text('Topic #17 · Peer Tutor Board'),
          ),
        ],
      ),
    );
  }
}
