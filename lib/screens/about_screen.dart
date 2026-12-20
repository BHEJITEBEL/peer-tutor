import 'package:flutter/material.dart';
import 'package:tutor_board/theme/app_theme.dart';

/// Screen 4: app info and team names.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _team = [
    ('Imran Hakim bin Zaini', '2311057'),
    ('Ashraf Mohammed Aman', '2325825'),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // ---------- App header ----------
          Container(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: headerGradient(colors),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: colors.onPrimary.withValues(alpha: 0.18),
                  child: Icon(Icons.school, size: 44, color: colors.onPrimary),
                ),
                const SizedBox(height: 12),
                Text(
                  'TutorBoard',
                  textAlign: TextAlign.center,
                  style: text.headlineMedium?.copyWith(color: colors.onPrimary),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.onPrimary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Version 1.0.0',
                    textAlign: TextAlign.center,
                    style: text.labelMedium?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                'A peer tutor board where students offering to tutor are listed '
                'with their subject, rate and availability. Filter by subject code '
                'to find help for your course.',
                textAlign: TextAlign.center,
                style: text.bodyLarge?.copyWith(height: 1.45),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text('Team', style: text.titleMedium),
          ),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (i, (name, matric)) in _team.indexed) ...[
                  if (i > 0) const Divider(indent: 72),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      child: const Icon(Icons.person_rounded),
                    ),
                    title: Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(matric),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colors.tertiaryContainer,
                foregroundColor: colors.onTertiaryContainer,
                child: const Icon(Icons.class_rounded),
              ),
              title: const Text(
                'CSCI 4311 Mobile Application Development',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Topic #17 · Peer Tutor Board'),
            ),
          ),
        ],
      ),
    );
  }
}
