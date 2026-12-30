import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/models/warranty_item.dart';
import 'package:warrantybox/pages/login_pages.dart';
import 'package:warrantybox/theme/theme_data.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.userName, required this.items});

  final String userName;
  final List<WarrantyItem> items;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notifications = true;

  void _soon() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Coming soon')));
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPages()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.userName;
    final email = '${name.toLowerCase().replaceAll(' ', '.')}@example.com';
    final total = widget.items.fold<double>(0, (sum, i) => sum + i.price);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text('Profile', style: AppText.display(32)),
          const SizedBox(height: 24),
          Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: AppColors.ink,
              child: Text(
                name.isEmpty ? '?' : name[0].toUpperCase(),
                style: AppText.display(36, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Center(child: Text(name, style: AppText.display(26))),
          const SizedBox(height: 2),
          Center(
            child: Text(email, style: AppText.body(14, color: AppColors.muted)),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.blush,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.items.length}',
                        style: AppText.display(28),
                      ),
                      Text('products tracked', style: AppText.body(13)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rs ${(total / 100000).toStringAsFixed(1)} lakh',
                        style: AppText.display(22),
                      ),
                      Text('total value', style: AppText.body(13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _Group(
            children: [
              _SettingRow(
                icon: Icons.notifications_none_rounded,
                title: 'Expiry reminders',
                trailing: Switch(
                  value: _notifications,
                  onChanged: (v) => setState(() => _notifications = v),
                ),
              ),
              _SettingRow(
                icon: Icons.timer_outlined,
                title: 'Remind me before',
                value: '30 days',
                onTap: _soon,
              ),
              _SettingRow(
                icon: Icons.cloud_upload_outlined,
                title: 'Backup and sync',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _Group(
            children: [
              _SettingRow(
                icon: Icons.help_outline_rounded,
                title: 'Help and support',
                onTap: _soon,
              ),
              _SettingRow(
                icon: Icons.info_outline_rounded,
                title: 'About Warranty Box',
                value: 'Version 1.0.0',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}

/// White rounded box that holds several rows with lines between them.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i != children.length - 1) {
        rows.add(const Divider(indent: 56));
      }
    }

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(children: rows),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    this.value,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: AppColors.ink),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppText.body(15, weight: FontWeight.w500),
              ),
            ),
            if (value != null)
              Text(value!, style: AppText.body(14, color: AppColors.muted)),
            // ignore: use_null_aware_elements
            if (trailing != null) trailing!,
            if (trailing == null && onTap != null)
              const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
