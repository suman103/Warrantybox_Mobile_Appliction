import 'package:warrantybox/models/warranty_item.dart';

class ReminderItem {
  const ReminderItem({
    required this.warranty,
    required this.daysBefore,
    this.enabled = true,
  });

  final WarrantyItem warranty;
  final int daysBefore;
  final bool enabled;

  /// The day the reminder is sent.
  DateTime get remindOn =>
      warranty.expiryDate.subtract(Duration(days: daysBefore));

  bool get isSent => remindOn.isBefore(DateTime.now());

  ReminderItem copyWith({bool? enabled}) {
    return ReminderItem(
      warranty: warranty,
      daysBefore: daysBefore,
      enabled: enabled ?? this.enabled,
    );
  }
}
