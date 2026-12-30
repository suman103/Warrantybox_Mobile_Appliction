import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/warranty_details_sheet.dart';
import 'package:warrantybox/widgets/warranty_tiles.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key, required this.items});

  final List<WarrantyItem> items;

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final _search = TextEditingController();
  String _query = '';
  WarrantyStatus? _status; // null = show all
  bool _grid = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<WarrantyItem> get _filtered {
    return widget.items.where((i) {
      final okStatus = _status == null || i.status == _status;
      final okQuery =
          _query.isEmpty ||
          i.name.toLowerCase().contains(_query) ||
          i.brand.toLowerCase().contains(_query);
      return okStatus && okQuery;
    }).toList()..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
  }

  int _count(WarrantyStatus? status) => status == null
      ? widget.items.length
      : widget.items.where((i) => i.status == status).length;

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    final filters = <(WarrantyStatus?, String)>[
      (null, 'All'),
      (WarrantyStatus.active, 'Active'),
      (WarrantyStatus.expiring, 'Expiring'),
      (WarrantyStatus.expired, 'Expired'),
    ];

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Products', style: AppText.display(32)),
                      const SizedBox(height: 2),
                      Text(
                        '${list.length} of ${widget.items.length} shown',
                        style: AppText.body(14, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                _ViewToggle(
                  grid: _grid,
                  onChanged: (v) => setState(() => _grid = v),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: TextField(
              controller: _search,
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search by name or brand',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                for (final f in filters)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _FilterPill(
                      label: '${f.$2} ${_count(f.$1)}',
                      selected: _status == f.$1,
                      onTap: () => setState(() => _status = f.$1),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: list.isEmpty
                ? const _EmptyState()
                : _grid
                ? GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 176,
                        ),
                    itemCount: list.length,
                    itemBuilder: (context, i) => WarrantyGridCard(
                      item: list[i],
                      onTap: () => showWarrantyDetails(context, list[i]),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: list.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, i) => WarrantyListTile(
                      item: list[i],
                      onTap: () => showWarrantyDetails(context, list[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// List / grid switch at the top right.
class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.grid, required this.onChanged});

  final bool grid;
  final ValueChanged<bool> onChanged;

  Widget _button(IconData icon, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 36,
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Icon(
          icon,
          size: 20,
          color: selected ? Colors.white : AppColors.muted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          _button(Icons.view_list_rounded, !grid, () => onChanged(false)),
          _button(Icons.grid_view_rounded, grid, () => onChanged(true)),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : Colors.white,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: selected ? AppColors.ink : AppColors.line),
        ),
        child: Text(
          label,
          style: AppText.body(
            14,
            weight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 44, color: AppColors.muted),
            const SizedBox(height: 12),
            Text('No products found', style: AppText.display(20)),
            const SizedBox(height: 6),
            Text(
              'Try a different name or choose another filter.',
              textAlign: TextAlign.center,
              style: AppText.body(14, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
