import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/app_notification.dart';
import 'package:tutor_board/widgets/empty_state.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.notifications, required this.onChanged});
  final List<AppNotification> notifications;
  final Future<void> Function(List<AppNotification>) onChanged;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _unreadOnly = false;

  @override
  Widget build(BuildContext context) {
    final visible = widget.notifications.where((n) => !_unreadOnly || !n.read).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final unread = widget.notifications.where((n) => !n.read).length;
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Notifications'),
          Text('$unread unread', style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w400)),
        ]),
        actions: [
          TextButton(onPressed: unread == 0 ? null : () => widget.onChanged(widget.notifications.map((n) => n.copyWith(read: true)).toList()), child: const Text('Mark all read')),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(children: [
            ChoiceChip(label: const Text('All'), selected: !_unreadOnly, onSelected: (_) => setState(() => _unreadOnly = false)),
            const SizedBox(width: 8),
            ChoiceChip(label: const Text('Unread'), selected: _unreadOnly, onSelected: (_) => setState(() => _unreadOnly = true)),
          ]),
        ),
        Expanded(
          child: visible.isEmpty
              ? const EmptyState(icon: Icons.notifications_none, title: 'You are all caught up', message: 'New requests and session updates will appear here.')
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: visible.length,
                  itemBuilder: (context, index) {
                    final item = visible[index];
                    final color = _color(item.type);
                    return Card(
                      color: item.read ? Colors.white : const Color(0xFFFAF9FE),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          final updated = widget.notifications.map((n) => n.id == item.id ? n.copyWith(read: true) : n).toList();
                          widget.onChanged(updated);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(13),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Container(width: 38, height: 38, decoration: BoxDecoration(color: color.withValues(alpha: .11), borderRadius: BorderRadius.circular(12)), child: Icon(_icon(item.type), color: color, size: 20)),
                            const SizedBox(width: 11),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Row(children: [
                                Expanded(child: Text(item.title, style: TextStyle(fontWeight: item.read ? FontWeight.w500 : FontWeight.w700, fontSize: 13))),
                                if (!item.read) Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.violet, shape: BoxShape.circle)),
                              ]),
                              const SizedBox(height: 4),
                              Text(item.message, style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.4)),
                              const SizedBox(height: 6),
                              Text(_timeLabel(item.createdAt), style: const TextStyle(color: AppColors.muted, fontSize: 10)),
                            ])),
                          ]),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }

  Color _color(String type) => switch (type) {
        'request' => AppColors.violet,
        'accepted' => AppColors.green,
        'reminder' => AppColors.blue,
        'review' => AppColors.amber,
        'cancelled' || 'declined' => AppColors.coral,
        _ => AppColors.muted,
      };

  IconData _icon(String type) => switch (type) {
        'request' => Icons.mail_outline,
        'accepted' => Icons.check_circle_outline,
        'reminder' => Icons.schedule_outlined,
        'review' => Icons.star_outline,
        'cancelled' || 'declined' => Icons.info_outline,
        _ => Icons.notifications_none,
      };

  String _timeLabel(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes} min ago';
    if (difference.inDays < 1) return '${difference.inHours} hr ago';
    return '${date.day}/${date.month}/${date.year}';
  }
}
