import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';

Color statusColor(WarrantyStatus status) {
  switch (status) {
    case WarrantyStatus.active:
      return AppColors.active;
    case WarrantyStatus.expiring:
      return AppColors.expiring;
    case WarrantyStatus.expired:
      return AppColors.expired;
  }
}

/// Small pill that shows Active, Expiring soon or Expired.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final WarrantyStatus status;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: AppText.body(12, color: color, weight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
