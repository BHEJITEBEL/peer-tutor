import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _team = [
    ('Imran Hakim bin Zaini', '2311057'),
    ('Ashraf Mohammed Aman', '2325825'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('About TutorBoard')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.violet, AppColors.violet2]), borderRadius: BorderRadius.circular(18)),
            child: const Column(children: [
              CircleAvatar(radius: 30, backgroundColor: Colors.white24, foregroundColor: Colors.white, child: Icon(Icons.school_outlined, size: 32)),
              SizedBox(height: 12),
              Text('TutorBoard', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
              SizedBox(height: 5),
              Text('IIUM Peer-to-Peer Tutoring Platform', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 13)),
            ]),
          ),
          const SizedBox(height: 18),
          const Text('TutorBoard helps university students discover peers who can support them with specific subjects and courses. Students can browse tutor listings, save tutors and request sessions. Students who tutor can manage their listings, requests and availability.', style: TextStyle(height: 1.5, fontSize: 14)),
          const SizedBox(height: 22),
          Text('Project details', style: Theme.of(context).textTheme.titleMedium),
          const Card(child: Column(children: [
            ListTile(leading: Icon(Icons.class_outlined, color: AppColors.violet), title: Text('CSCI 4311 · Mobile Application Development'), subtitle: Text('Topic #17 · Peer Tutor Board')),
            Divider(height: 1),
            ListTile(leading: Icon(Icons.code, color: AppColors.violet), title: Text('Version 1.0.0'), subtitle: Text('Flutter prototype · Local demo storage')),
          ])),
          const SizedBox(height: 22),
          Text('Team members', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final (name, matric) in _team)
            Card(child: ListTile(
              leading: const CircleAvatar(backgroundColor: AppColors.soft, foregroundColor: AppColors.violet, child: Icon(Icons.person_outline)),
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              subtitle: Text('Matric no. $matric'),
            )),
          const SizedBox(height: 12),
          const Text('All accounts and sample records are fictional and stored locally for demonstration.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
        ]),
      );
}
