import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/seal_ring.dart';
import 'package:warrantybox/widgets/status_chip.dart';
import 'package:warrantybox/widgets/warranty_tiles.dart';

/// Opens the product details from the bottom of the screen.
Future<void> showWarrantyDetails(BuildContext context, WarrantyItem item) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _DetailsSheet(item: item),
  );
}

class _DetailsSheet extends StatelessWidget {
  const _DetailsSheet({required this.item});

  final WarrantyItem item;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(item.status);
    final expired = item.status == WarrantyStatus.expired;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CategoryTile(category: item.category),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: AppText.display(22)),
                      const SizedBox(height: 2),
                      Text(
                        item.brand,
                        style: AppText.body(14, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SealRing(
              size: 150,
              strokeWidth: 9,
              ticks: true,
              progress: item.progress,
              color: color,
              trackColor: color.withValues(alpha: 0.15),
              child: expired
                  ? Text('Expired', style: AppText.display(22, color: color))
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${item.daysLeft}', style: AppText.display(40)),
                        Text(
                          item.daysLeft == 1 ? 'day left' : 'days left',
                          style: AppText.body(13, color: AppColors.muted),
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 16),
            StatusChip(status: item.status),
            const SizedBox(height: 24),
            _Row(label: 'Bought on', value: item.purchaseDate.short),
            _Row(label: 'Warranty ends', value: item.expiryDate.short),
            _Row(label: 'Warranty length', value: item.lengthLabel),
            _Row(label: 'Bought from', value: item.store),
            _Row(label: 'Price', value: item.priceLabel, last: true),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.last = false});

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppText.body(14, color: AppColors.muted)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppText.body(14, weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
