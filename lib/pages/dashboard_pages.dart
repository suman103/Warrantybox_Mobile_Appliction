import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/dummy_data.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/pages/bottom_pages/home_page.dart';
import 'package:warrantybox/pages/bottom_pages/products_page.dart';
import 'package:warrantybox/pages/bottom_pages/profile_page.dart';
import 'package:warrantybox/pages/bottom_pages/reminders_page.dart';
import 'package:warrantybox/theme/theme_data.dart';

/// Main screen with the bottom navigation bar.
class DashboardPages extends StatefulWidget {
  const DashboardPages({super.key, this.userName = ''});

  final String userName;

  @override
  State<DashboardPages> createState() => _DashboardPagesState();
}

class _DashboardPagesState extends State<DashboardPages> {
  int _index = 0;
  final List<WarrantyItem> _items = DummyData.warranties();

  String get _name =>
      widget.userName.trim().isEmpty ? 'Jennie' : widget.userName.trim();

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(
        items: _items,
        userName: _name,
        onSeeAll: () => setState(() => _index = 1),
      ),
      ProductsPage(items: _items),
      RemindersPage(items: _items),
      ProfilePage(userName: _name, items: _items),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // dark status bar icons
      child: Scaffold(
        body: IndexedStack(index: _index, children: pages),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.inventory_2_outlined),
                selectedIcon: Icon(Icons.inventory_2),
                label: 'Products',
              ),
              NavigationDestination(
                icon: Icon(Icons.notifications_none_rounded),
                selectedIcon: Icon(Icons.notifications),
                label: 'Reminders',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
