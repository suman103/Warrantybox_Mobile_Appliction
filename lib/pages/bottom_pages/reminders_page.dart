import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/dummy_data.dart';
import 'package:warrantybox/models/reminder_item.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/seal_ring.dart';
import 'package:warrantybox/widgets/status_chip.dart';
import 'package:warrantybox/widgets/warranty_tiles.dart';

class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key, required this.items});

  final List<WarrantyItem> items;

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  late List<ReminderItem> _reminders;

  @override
  void initState() {
    super.initState();
    _reminders = DummyData.reminders(widget.items);
  }

  void _toggle(ReminderItem reminder, bool value) {
    setState(() {
      final i = _reminders.indexOf(reminder);
      _reminders[i] = reminder.copyWith(enabled: value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final coming = _reminders.where((r) => !r.isSent).toList();
    final sent = _reminders.where((r) => r.isSent).toList();
    final on = _reminders.where((r) => r.enabled).length;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text('Reminders', style: AppText.display(32)),
          const SizedBox(height: 2),
          Text(
            '$on of ${_reminders.length} reminders switched on',
            style: AppText.body(14, color: AppColors.muted),
          ),
          if (coming.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Coming up',
              style: AppText.display(20, weight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (final r in coming)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ReminderTile(
                  reminder: r,
                  onChanged: (v) => _toggle(r, v),
                ),
              ),
          ],
          if (sent.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(
              'Already sent',
              style: AppText.display(20, weight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (final r in sent)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ReminderTile(
                  reminder: r,
                  onChanged: (v) => _toggle(r, v),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({required this.reminder, required this.onChanged});

  final ReminderItem reminder;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final item = reminder.warranty;
    final color = statusColor(item.status);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          SealRing(
            size: 50,
            strokeWidth: 5,
            progress: item.progress,
            color: color,
            trackColor: color.withValues(alpha: 0.15),
            child: RingDays(item: item),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(16, weight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  'Warranty ends ${item.expiryDate.short}',
                  style: AppText.body(13, color: AppColors.muted),
                ),
                const SizedBox(height: 4),
                Text(
                  reminder.isSent
                      ? 'Sent ${reminder.remindOn.short}'
                      : 'Reminder on ${reminder.remindOn.short}',
                  style: AppText.body(13, weight: FontWeight.w700),
                ),
              ],
            ),
          ),
          Switch(value: reminder.enabled, onChanged: onChanged),
        ],
      ),
    );
  }
}
