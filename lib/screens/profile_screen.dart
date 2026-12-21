import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.userName,
    required this.isTutorMode,
    required this.hasTutorListing,
    required this.onSwitchMode,
    required this.onCreateListing,
    required this.onNotifications,
    required this.onSettings,
    required this.onAbout,
  });

  final String userName;
  final bool isTutorMode;
  final bool hasTutorListing;
  final VoidCallback onSwitchMode;
  final VoidCallback onCreateListing;
  final VoidCallback onNotifications;
  final VoidCallback onSettings;
  final VoidCallback onAbout;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Card(child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
            const CircleAvatar(radius: 31, backgroundColor: AppColors.soft, foregroundColor: AppColors.violet, child: Text('MA', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(userName, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 3),
              const Text('KICT · Year 3 · Gombak Campus', style: TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 5),
              const Text('Demo student account', style: TextStyle(color: AppColors.violet, fontSize: 11, fontWeight: FontWeight.w600)),
            ])),
            IconButton(onPressed: onSettings, icon: const Icon(Icons.edit_outlined, color: AppColors.violet)),
          ]))),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: isTutorMode ? const [AppColors.blue, Color(0xFF5BA2F7)] : const [AppColors.violet, AppColors.violet2]),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(isTutorMode ? 'Tutor Mode is active' : 'Student Mode is active', style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(isTutorMode ? 'Manage your requests and teaching schedule.' : 'Find tutors and manage your sessions.', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ])),
              FilledButton.tonal(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.violet),
                onPressed: hasTutorListing ? onSwitchMode : onCreateListing,
                child: Text(hasTutorListing ? (isTutorMode ? 'Student' : 'Tutor') : 'Become a tutor'),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          Text('Account', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _ProfileTile(icon: Icons.notifications_none, title: 'Notifications', subtitle: 'Session requests and updates', onTap: onNotifications),
          _ProfileTile(icon: Icons.settings_outlined, title: 'Settings & help', subtitle: 'Preferences and frequently asked questions', onTap: onSettings),
          _ProfileTile(icon: Icons.info_outline, title: 'About TutorBoard', subtitle: 'Project information and team', onTap: onAbout),
          const SizedBox(height: 16),
          const Center(child: Text('TutorBoard · CSCI 4311 Prototype', style: TextStyle(color: AppColors.muted, fontSize: 11))),
        ]),
      );
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    leading: Icon(icon, color: AppColors.violet),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    subtitle: Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
    trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
    onTap: onTap,
  ));
}
