import 'product.dart';
import 'store.dart';
import 'voucher.dart';

class AppData {
  const AppData({
    required this.store,
    required this.products,
    required this.vouchers,
  });

  final Store store;
  final List<Product> products;
  final List<Voucher> vouchers;

  factory AppData.fromJson(Map<String, dynamic> json) {
    final productList = json['products'] as List<dynamic>? ?? <dynamic>[];
    final voucherList = json['vouchers'] as List<dynamic>? ?? <dynamic>[];

    return AppData(
      store: Store.fromJson(json['store'] as Map<String, dynamic>? ?? {}),
      products: productList
          .cast<Map<String, dynamic>>()
          .map(Product.fromJson)
          .toList(),
      vouchers: voucherList
          .cast<Map<String, dynamic>>()
          .map(Voucher.fromJson)
          .toList(),
    );
  }

  factory AppData.sample() {
    return const AppData(
      store: Store(
        id: 1,
        name: 'Paus Rawamangun',
        distanceKm: 1.6,
        isNearest: true,
        isBusy: true,
      ),
      products: <Product>[
        Product(
          id: 1,
          name: 'Butterscotch Sea Salt Latte',
          category: 'Coffee',
          price: 33000,
          badge: 'Best Seller',
          backgroundColor: 0xFFDDEED3,
        ),
        Product(
          id: 2,
          name: 'Americano',
          category: 'Coffee',
          price: 23000,
          badge: 'Top Ordered',
          backgroundColor: 0xFFF1DFCA,
        ),
        Product(
          id: 3,
          name: 'Iced Dark Chocolate',
          category: 'Chocolate',
          price: 41000,
          badge: 'Most Popular',
          backgroundColor: 0xFFD7F3E6,
        ),
        Product(
          id: 4,
          name: 'Matcha Cloud',
          category: 'Non Coffee',
          price: 37000,
          badge: 'Most Popular',
          backgroundColor: 0xFFE8D3C2,
        ),
      ],
      vouchers: <Voucher>[
        Voucher(
          id: 1,
          title: 'New User Voucher - Diskon 20% hingga Rp50K',
          subtitle: 'Tanpa min. belanja',
          expiredAt: '09 Jul 2026',
          minimumSpend: '-',
        ),
        Voucher(
          id: 2,
          title: 'Gratis Up Size untuk Pick Up',
          subtitle: 'Berlaku untuk minuman favorit',
          expiredAt: '30 Jun 2026',
          minimumSpend: 'Rp 35.000',
        ),
        Voucher(
          id: 3,
          title: 'Cashback Poin Kopi Pagi',
          subtitle: 'Dapatkan 5 poin tambahan',
          expiredAt: '15 Jul 2026',
          minimumSpend: 'Rp 50.000',
        ),
      ],
    );
  }
}
