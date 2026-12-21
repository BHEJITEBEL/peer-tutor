import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/models/availability_slot.dart';
import 'package:tutor_board/widgets/empty_state.dart';

class AvailabilityScreen extends StatelessWidget {
  const AvailabilityScreen({super.key, required this.slots, required this.onChanged});
  final List<AvailabilitySlot> slots;
  final Future<void> Function(List<AvailabilitySlot>) onChanged;

  static const _days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  @override
  Widget build(BuildContext context) {
    final sorted = slots.toList()..sort((a, b) {
      final dayCompare = _days.indexOf(a.day).compareTo(_days.indexOf(b.day));
      return dayCompare != 0 ? dayCompare : a.startTime.compareTo(b.startTime);
    });
    return Scaffold(
      appBar: AppBar(title: const Text('Availability')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addSlot(context),
        icon: const Icon(Icons.add),
        label: const Text('Add time slot'),
      ),
      body: sorted.isEmpty
          ? const EmptyState(icon: Icons.calendar_month_outlined, title: 'No availability added', message: 'Add the days and times when students can request a session.')
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text('Set the times you are available to teach. These slots are stored locally for this prototype.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
                ),
                for (final slot in sorted)
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: slot.available ? const Color(0xFFEAF7EF) : const Color(0xFFFDF0F1),
                        foregroundColor: slot.available ? AppColors.green : AppColors.coral,
                        child: Icon(slot.available ? Icons.event_available : Icons.event_busy),
                      ),
                      title: Text(slot.day, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${slot.startTime} – ${slot.endTime} · ${slot.available ? 'Available' : 'Unavailable'}'),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          final updated = [...slots];
                          final index = updated.indexWhere((item) => item.id == slot.id);
                          if (index < 0) return;
                          if (value == 'toggle') {
                            updated[index] = AvailabilitySlot(id: slot.id, day: slot.day, startTime: slot.startTime, endTime: slot.endTime, available: !slot.available);
                          } else if (value == 'delete') {
                            updated.removeAt(index);
                          }
                          onChanged(updated);
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(value: 'toggle', child: Text(slot.available ? 'Mark unavailable' : 'Mark available')),
                          const PopupMenuItem(value: 'delete', child: Text('Delete slot')),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Future<void> _addSlot(BuildContext context) async {
    String day = 'Monday';
    String start = '10:00';
    String end = '11:00';
    final result = await showDialog<AvailabilitySlot>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(builder: (context, setDialogState) => AlertDialog(
        title: const Text('Add availability'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          DropdownButtonFormField<String>(
            initialValue: day,
            decoration: const InputDecoration(labelText: 'Day'),
            items: _days.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
            onChanged: (value) => setDialogState(() => day = value ?? day),
          ),
          const SizedBox(height: 12),
          TextFormField(initialValue: start, decoration: const InputDecoration(labelText: 'Start time (e.g. 10:00)'), onChanged: (value) => start = value),
          const SizedBox(height: 12),
          TextFormField(initialValue: end, decoration: const InputDecoration(labelText: 'End time (e.g. 11:00)'), onChanged: (value) => end = value),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (start.trim().isEmpty || end.trim().isEmpty || start.trim() == end.trim()) return;
              Navigator.pop(dialogContext, AvailabilitySlot(id: 'av_${DateTime.now().microsecondsSinceEpoch}', day: day, startTime: start.trim(), endTime: end.trim()));
            },
            child: const Text('Add slot'),
          ),
        ],
      )),
    );
    if (result != null) await onChanged([...slots, result]);
  }
}
