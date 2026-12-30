import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

enum WarrantyStatus {
  active('Active'),
  expiring('Expiring soon'),
  expired('Expired');

  const WarrantyStatus(this.label);
  final String label;
}

enum ProductCategory {
  phone('Phone', Icons.smartphone),
  laptop('Laptop', Icons.laptop_mac),
  tv('TV', Icons.tv),
  kitchen('Kitchen', Icons.kitchen),
  audio('Audio', Icons.headphones),
  wearable('Wearable', Icons.watch),
  home('Home', Icons.local_laundry_service),
  camera('Camera', Icons.photo_camera);

  const ProductCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

extension ShortDate on DateTime {
  /// Example: 12 Mar 2027
  String get short => '$day ${_months[month - 1]} $year';
}

DateTime _dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

class WarrantyItem {
  const WarrantyItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.store,
    required this.price,
    required this.purchaseDate,
    required this.expiryDate,
  });

  final String id;
  final String name;
  final String brand;
  final ProductCategory category;
  final String store;
  final double price;
  final DateTime purchaseDate;
  final DateTime expiryDate;

  /// Length of the whole warranty in days.
  int get totalDays => math.max(
    1,
    _dateOnly(expiryDate).difference(_dateOnly(purchaseDate)).inDays,
  );

  /// Days from today until the warranty ends (negative if it has ended).
  int get daysLeft =>
      _dateOnly(expiryDate).difference(_dateOnly(DateTime.now())).inDays;

  WarrantyStatus get status {
    if (daysLeft < 0) return WarrantyStatus.expired;
    if (daysLeft <= 30) return WarrantyStatus.expiring;
    return WarrantyStatus.active;
  }

  /// 1.0 = full warranty left, 0.0 = nothing left.
  double get progress => (daysLeft / totalDays).clamp(0.0, 1.0).toDouble();

  String get daysLabel {
    final d = daysLeft;
    if (d < 0) return 'Expired ${-d} ${-d == 1 ? 'day' : 'days'} ago';
    if (d == 0) return 'Ends today';
    if (d == 1) return '1 day left';
    return '$d days left';
  }

  String get priceLabel {
    final digits = price.round().toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => ',',
    );
    return 'Rs $digits';
  }

  String get lengthLabel {
    final months = (totalDays / 30).round();
    if (months >= 24 && months % 12 == 0) return '${months ~/ 12} years';
    if (months == 12) return '1 year';
    return '$months months';
  }
}
