import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/seal_ring.dart';
import 'package:warrantybox/widgets/status_chip.dart';
import 'package:warrantybox/widgets/warranty_details_sheet.dart';
import 'package:warrantybox/widgets/warranty_tiles.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.items,
    required this.userName,
    required this.onSeeAll,
  });

  final List<WarrantyItem> items;
  final String userName;
  final VoidCallback onSeeAll;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  int _count(WarrantyStatus status) =>
      items.where((i) => i.status == status).length;

  @override
  Widget build(BuildContext context) {
    final upcoming =
        items.where((i) => i.status != WarrantyStatus.expired).toList()
          ..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
    final next = upcoming.isEmpty ? null : upcoming.first;

    final alsoExpiring = upcoming
        .where((i) => i.status == WarrantyStatus.expiring && i != next)
        .toList();

    final recent = [...items]
      ..sort((a, b) => b.purchaseDate.compareTo(a.purchaseDate));

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          _Header(greeting: _greeting, name: userName),
          const SizedBox(height: 24),
          if (next != null)
            _NextToExpireCard(
              item: next,
              onTap: () => showWarrantyDetails(context, next),
            ),
          const SizedBox(height: 16),
          _StatsStrip(
            active: _count(WarrantyStatus.active),
            expiring: _count(WarrantyStatus.expiring),
            expired: _count(WarrantyStatus.expired),
          ),
          if (alsoExpiring.isNotEmpty) ...[
            const SizedBox(height: 28),
            const _SectionTitle('Also expiring soon'),
            const SizedBox(height: 12),
            for (final item in alsoExpiring)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: WarrantyListTile(
                  item: item,
                  onTap: () => showWarrantyDetails(context, item),
                ),
              ),
          ],
          const SizedBox(height: 18),
          _SectionTitle(
            'Recently added',
            action: 'See all',
            onAction: onSeeAll,
          ),
          const SizedBox(height: 12),
          for (final item in recent.take(4))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: WarrantyListTile(
                item: item,
                onTap: () => showWarrantyDetails(context, item),
              ),
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.greeting, required this.name});

  final String greeting;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: AppText.body(14, color: AppColors.muted)),
              const SizedBox(height: 2),
              Text(name, style: AppText.display(28)),
            ],
          ),
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.ink,
          child: Text(
            name.isEmpty ? '?' : name[0].toUpperCase(),
            style: AppText.display(20, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

/// Big dark card for the warranty that ends first.
class _NextToExpireCard extends StatelessWidget {
  const _NextToExpireCard({required this.item, required this.onTap});

  final WarrantyItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ringColor = item.status == WarrantyStatus.expiring
        ? const Color(0xFFF2B84B)
        : AppColors.blush;

    return Material(
      color: AppColors.ink,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next to expire',
                      style: AppText.body(13, color: Colors.white60),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.display(24, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.brand,
                      style: AppText.body(14, color: Colors.white70),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Ends ${item.expiryDate.short}',
                      style: AppText.body(
                        14,
                        color: Colors.white,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SealRing(
                size: 116,
                strokeWidth: 8,
                ticks: true,
                progress: item.progress,
                color: ringColor,
                trackColor: Colors.white.withValues(alpha: 0.14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${item.daysLeft}',
                      style: AppText.display(32, color: Colors.white),
                    ),
                    Text(
                      item.daysLeft == 1 ? 'day left' : 'days left',
                      style: AppText.body(12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One white strip with three counts (not three separate cards).
class _StatsStrip extends StatelessWidget {
  const _StatsStrip({
    required this.active,
    required this.expiring,
    required this.expired,
  });

  final int active;
  final int expiring;
  final int expired;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: SizedBox(
        height: 58,
        child: Row(
          children: [
            Expanded(
              child: _Stat(
                count: active,
                status: WarrantyStatus.active,
                label: 'Active',
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: _Stat(
                count: expiring,
                status: WarrantyStatus.expiring,
                label: 'Expiring',
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: _Stat(
                count: expired,
                status: WarrantyStatus.expired,
                label: 'Expired',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.count, required this.status, required this.label});

  final int count;
  final WarrantyStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(status);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('$count', style: AppText.display(26)),
        const SizedBox(height: 2),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(label, style: AppText.body(12, color: AppColors.muted)),
          ],
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: AppText.display(20, weight: FontWeight.w700),
          ),
        ),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}
