import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/seal_ring.dart';
import 'package:warrantybox/widgets/status_chip.dart';

/// Square tile with the category icon (phone, TV, laptop...).
class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.category, this.size = 48});

  final ProductCategory category;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.mist,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(category.icon, color: AppColors.ink, size: size * 0.5),
    );
  }
}

/// The number of days shown in the middle of a small seal ring.
class RingDays extends StatelessWidget {
  const RingDays({super.key, required this.item});

  final WarrantyItem item;

  @override
  Widget build(BuildContext context) {
    final d = item.daysLeft;
    return Padding(
      padding: const EdgeInsets.all(10),
      child: FittedBox(
        child: Text(
          d < 0 ? '!' : '$d',
          style: AppText.display(14, weight: FontWeight.w700),
        ),
      ),
    );
  }
}

/// One product as a row. Used in list view.
class WarrantyListTile extends StatelessWidget {
  const WarrantyListTile({super.key, required this.item, required this.onTap});

  final WarrantyItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(item.status);
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.line),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CategoryTile(category: item.category),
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
                      item.brand,
                      style: AppText.body(13, color: AppColors.muted),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.daysLabel,
                      style: AppText.body(
                        13,
                        color: color,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SealRing(
                size: 50,
                strokeWidth: 5,
                progress: item.progress,
                color: color,
                trackColor: color.withValues(alpha: 0.15),
                child: RingDays(item: item),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One product as a card. Used in grid view.
class WarrantyGridCard extends StatelessWidget {
  const WarrantyGridCard({super.key, required this.item, required this.onTap});

  final WarrantyItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(item.status);
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.line),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryTile(category: item.category, size: 44),
                  SealRing(
                    size: 44,
                    strokeWidth: 4.5,
                    progress: item.progress,
                    color: color,
                    trackColor: color.withValues(alpha: 0.15),
                    child: RingDays(item: item),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.body(16, weight: FontWeight.w700, height: 1.25),
              ),
              const SizedBox(height: 2),
              Text(item.brand, style: AppText.body(13, color: AppColors.muted)),
              const Spacer(),
              Text(
                item.daysLabel,
                style: AppText.body(13, color: color, weight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
