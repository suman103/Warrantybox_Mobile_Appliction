import 'package:warrantybox/models/reminder_item.dart';
import 'package:warrantybox/models/warranty_item.dart';

/// Fake data for the demo. Dates are set relative to today, so there are
/// always some active, expiring and expired products on screen.
class DummyData {
  DummyData._();

  static List<WarrantyItem> warranties() {
    final now = DateTime.now();
    DateTime ago(int days) => now.subtract(Duration(days: days));
    DateTime ahead(int days) => now.add(Duration(days: days));

    return [
      WarrantyItem(
        id: 'w1',
        name: 'iPhone 15 Pro',
        brand: 'Apple',
        category: ProductCategory.phone,
        store: 'New Road Mobile Hub',
        price: 164900,
        purchaseDate: ago(335),
        expiryDate: ahead(30),
      ),
      WarrantyItem(
        id: 'w2',
        name: 'MacBook Air M2',
        brand: 'Apple',
        category: ProductCategory.laptop,
        store: 'Putalisadak Digital Mart',
        price: 189000,
        purchaseDate: ago(200),
        expiryDate: ahead(165),
      ),
      WarrantyItem(
        id: 'w3',
        name: 'Bravia 55" 4K TV',
        brand: 'Sony',
        category: ProductCategory.tv,
        store: 'Putalisadak Digital Mart',
        price: 98500,
        purchaseDate: ago(500),
        expiryDate: ahead(230),
      ),
      WarrantyItem(
        id: 'w4',
        name: 'Double door fridge',
        brand: 'Samsung',
        category: ProductCategory.kitchen,
        store: 'Baneshwor Home Needs',
        price: 72000,
        purchaseDate: ago(100),
        expiryDate: ahead(630),
      ),
      WarrantyItem(
        id: 'w5',
        name: 'WH-1000XM5',
        brand: 'Sony',
        category: ProductCategory.audio,
        store: 'Online order',
        price: 41000,
        purchaseDate: ago(420),
        expiryDate: ago(55),
      ),
      WarrantyItem(
        id: 'w6',
        name: 'Galaxy Watch 6',
        brand: 'Samsung',
        category: ProductCategory.wearable,
        store: 'New Road Mobile Hub',
        price: 36500,
        purchaseDate: ago(350),
        expiryDate: ahead(15),
      ),
      WarrantyItem(
        id: 'w7',
        name: 'Front load washer',
        brand: 'Whirlpool',
        category: ProductCategory.home,
        store: 'Baneshwor Home Needs',
        price: 54000,
        purchaseDate: ago(60),
        expiryDate: ahead(670),
      ),
      WarrantyItem(
        id: 'w8',
        name: 'EOS R50',
        brand: 'Canon',
        category: ProductCategory.camera,
        store: 'Online order',
        price: 112000,
        purchaseDate: ago(800),
        expiryDate: ago(70),
      ),
    ];
  }

  /// One reminder for every warranty that has not ended yet.
  static List<ReminderItem> reminders(List<WarrantyItem> items) {
    final upcoming =
        items.where((i) => i.status != WarrantyStatus.expired).toList()
          ..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));

    return [
      for (var i = 0; i < upcoming.length; i++)
        ReminderItem(warranty: upcoming[i], daysBefore: i < 2 ? 30 : 14),
    ];
  }
}
