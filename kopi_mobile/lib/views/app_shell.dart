import 'package:flutter/material.dart';

import '../controllers/app_controller.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/voucher.dart';

const _green = Color(0xFF006B45);
const _dark = Color(0xFF202124);
const _muted = Color(0xFF7A7D80);
const _softGreen = Color(0xFFF0F7DE);

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.showOnboarding) {
          return OnboardingView(controller: controller);
        }

        final pages = <Widget>[
          HomePage(controller: controller),
          VoucherPage(controller: controller),
          OrderHistoryPage(controller: controller),
          AccountPage(controller: controller),
        ];

        return Scaffold(
          body: SafeArea(child: pages[controller.selectedTab]),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.selectedTab,
            onTap: controller.changeTab,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: _green,
            unselectedItemColor: const Color(0xFF666666),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800),
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_offer_outlined),
                activeIcon: Icon(Icons.local_offer),
                label: 'Voucher',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long_outlined),
                activeIcon: Icon(Icons.receipt_long),
                label: 'Pesanan',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Akun',
              ),
            ],
          ),
        );
      },
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
                child: Image.asset(
                  'assets/images/hero_coffee.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 22),
            const _Dots(count: 3, active: 0),
            const SizedBox(height: 22),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: <Widget>[
                  Text(
                    'Pengalaman Terbaik Menikmati Kopi',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _green,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 18),
                  Text(
                    'Nikmati segelas kopi penuh rasa dari Kopi Pagi hanya dalam satu aplikasi.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _dark,
                      fontSize: 20,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 34),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Text('ID', style: TextStyle(fontWeight: FontWeight.w800)),
              label: const Text('Indonesia'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _dark,
                minimumSize: const Size(220, 56),
                side: const BorderSide(color: Color(0xFFB9B9B9)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
            ),
            const SizedBox(height: 26),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: FilledButton(
                onPressed: controller.skipOnboarding,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(64),
                  backgroundColor: _green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
                child: const Text(
                  'Masuk',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
              ),
            ),
            TextButton(
              onPressed: controller.skipOnboarding,
              child: const Text(
                'Lewati tahap ini',
                style: TextStyle(
                  color: _green,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        RefreshIndicator(
          onRefresh: controller.load,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 112),
            children: <Widget>[
              _HeroPromo(controller: controller),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _PointCard(),
                    const SizedBox(height: 28),
                    const Text(
                      'Hi SEANDY ADRYAN, Pesan Sekarang?',
                      style: TextStyle(
                        color: _dark,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _ModeCard(
                            title: 'Pick Up',
                            subtitle: 'Ambil di store tanpa antri',
                            color: const Color(0xFFF7FAE9),
                            icon: Icons.storefront,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => MenuPage(controller: controller),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _ModeCard(
                            title: 'Delivery',
                            subtitle: 'Garansi tepat waktu dijamin',
                            color: const Color(0xFFFFF4ED),
                            icon: Icons.delivery_dining,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Yang Menarik di Kopi Pagi',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: const <Widget>[
                        Expanded(
                          child: _FeatureCard(
                            icon: Icons.card_giftcard,
                            title: 'PagiPlan',
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: _FeatureCard(
                            icon: Icons.coffee_maker,
                            title: 'Catering',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (controller.cartQuantity > 0)
          Positioned(
            left: 24,
            right: 24,
            bottom: 16,
            child: _CartBar(controller: controller),
          ),
      ],
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            ListView(
              padding: const EdgeInsets.only(bottom: 114),
              children: <Widget>[
                _PickupHeader(controller: controller),
                if (controller.store.isBusy)
                  const Padding(
                    padding: EdgeInsets.fromLTRB(24, 10, 24, 12),
                    child: _BusyBanner(),
                  ),
                const _CategoryChips(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 10),
                  child: Row(
                    children: const <Widget>[
                      Icon(Icons.star, color: Color(0xFFFFD84A), size: 34),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Must Try!',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      Text('7 item', style: TextStyle(color: _muted, fontSize: 16)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 22,
                      childAspectRatio: 0.58,
                    ),
                    itemBuilder: (context, index) {
                      return _ProductCard(
                        product: controller.products[index],
                        onAdd: () => controller.addProduct(controller.products[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
            if (controller.cartQuantity > 0)
              Positioned(
                left: 24,
                right: 24,
                bottom: 18,
                child: _CartBar(controller: controller),
              ),
          ],
        ),
      ),
    );
  }
}

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final item = controller.firstCartItem;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 100),
          children: <Widget>[
            Container(
              color: _softGreen,
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
              child: Row(
                children: <Widget>[
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE7F0C5),
                    foregroundColor: _green,
                    child: Icon(Icons.storefront),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Pick Up',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w900)),
                        Text('Ambil di store tanpa antri',
                            style: TextStyle(color: _muted, fontSize: 15)),
                      ],
                    ),
                  ),
                  OutlinedButton(onPressed: () {}, child: const Text('Ubah')),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'Ambil pesananmu di',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 18),
                  _StoreLine(controller: controller),
                  const SizedBox(height: 30),
                  const Divider(thickness: 8, color: Color(0xFFF2F2F2)),
                  const SizedBox(height: 24),
                  const Text(
                    'Detail Pesanan',
                    style: TextStyle(
                      color: _green,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (item != null) _CheckoutItem(item: item, controller: controller),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    child: Divider(color: Color(0xFFEAEAEA)),
                  ),
                  Row(
                    children: <Widget>[
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('Ada tambahan lagi?',
                                style: TextStyle(
                                    fontSize: 19, fontWeight: FontWeight.w800)),
                            SizedBox(height: 4),
                            Text('Kamu masih bisa tambahin menu lain, ya.',
                                style: TextStyle(color: _muted)),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Tambah'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary: const CircleAvatar(
                      backgroundColor: Color(0xFFF3F1DE),
                      foregroundColor: _green,
                      child: Icon(Icons.shopping_bag_outlined),
                    ),
                    title: const Text('Perlu tas belanja?',
                        style: TextStyle(fontWeight: FontWeight.w900)),
                    subtitle: const Text('Rp 3.000'),
                    value: controller.needShoppingBag,
                    onChanged: controller.toggleBag,
                  ),
                  const SizedBox(height: 24),
                  const Text('Voucher Diskon',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 18),
                  _VoucherMini(voucher: controller.vouchers.first),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: _green,
              minimumSize: const Size.fromHeight(62),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Pesan Sekarang - ${rupiah(controller.total)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
          ),
        ),
      ),
    );
  }
}

class VoucherPage extends StatelessWidget {
  const VoucherPage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
      children: <Widget>[
        const Center(
          child: Text('Voucher',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 32),
        TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.local_offer, color: _green),
            hintText: 'Punya kode promo? Masukkan disini',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
        ),
        const SizedBox(height: 28),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _TabLabel(text: 'Voucher', active: true),
            _TabLabel(text: 'My PagiPlan', active: false),
            _TabLabel(text: 'Rewards', active: false),
          ],
        ),
        const SizedBox(height: 28),
        Row(
          children: <Widget>[
            const Expanded(
              child: Text('Voucher Belanja',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
            ),
            Text('${controller.vouchers.length} voucher',
                style: const TextStyle(color: _muted, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 18),
        ...controller.vouchers.map(
          (voucher) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _VoucherCard(voucher: voucher),
          ),
        ),
      ],
    );
  }
}

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const <Widget>[
        Padding(
          padding: EdgeInsets.fromLTRB(24, 26, 24, 0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: Text(
                    'Riwayat Pemesanan',
                    style: TextStyle(
                      color: _green,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              Icon(Icons.tune, color: _green, size: 34),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.receipt_long_outlined,
                    size: 112, color: Color(0xFFB8B8B8)),
                SizedBox(height: 28),
                Text(
                  'Belum Ada Riwayat Pemesanan',
                  style: TextStyle(
                    color: Color(0xFF8B8B8B),
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
      children: const <Widget>[
        Center(
          child: Text('Akun',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        ),
        SizedBox(height: 36),
        _ProfileCard(),
        SizedBox(height: 20),
        _ReferralCard(),
        SizedBox(height: 30),
        _AccountTile(label: 'Alamat Tersimpan'),
        _AccountTile(label: 'Pembayaran'),
        _AccountTile(label: 'Pusat Bantuan'),
        _AccountTile(label: 'Pengaturan'),
        SizedBox(height: 18),
        _AccountTile(label: 'Syarat dan Ketentuan'),
        _AccountTile(label: 'Kebijakan Privasi'),
        SizedBox(height: 18),
        Row(
          children: <Widget>[
            Expanded(
              child: Text('Media Sosial',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            ),
            _Social(icon: Icons.camera_alt, color: Color(0xFFE84B75)),
            _Social(icon: Icons.facebook, color: Color(0xFF1877F2)),
            _Social(icon: Icons.play_arrow, color: Color(0xFFFF0000)),
            _Social(icon: Icons.close, color: Colors.black),
          ],
        ),
      ],
    );
  }
}

class _HeroPromo extends StatelessWidget {
  const _HeroPromo({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.06,
          child: Image.asset(
            'assets/images/hero_coffee.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          right: 24,
          top: 22,
          child: IconButton.filled(
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: const Color(0xDD202124)),
            icon: const Icon(Icons.notifications, color: Colors.white),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: -78,
          child: Card(
            elevation: 5,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: <Widget>[
                  Row(
                    children: const <Widget>[
                      _Pill(label: '5 Poin'),
                      Spacer(),
                      Icon(Icons.monetization_on, color: Color(0xFFFFCB45)),
                      Icon(Icons.monetization_on, color: Color(0xFFFFCB45)),
                      Icon(Icons.monetization_on, color: Color(0xFFFFCB45)),
                    ],
                  ),
                  const Divider(height: 32),
                  Row(
                    children: const <Widget>[
                      Expanded(
                        child: Text(
                          'Tukarkan poinmu dengan hadiah menarik',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ),
                      Icon(Icons.chevron_right),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          bottom: 10,
          child: _Dots(count: 5, active: 0),
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}

class _PickupHeader extends StatelessWidget {
  const _PickupHeader({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[Colors.white, Color(0xFFF1FACB)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_ios_new),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search, color: _green, size: 32),
              ),
            ],
          ),
          Row(
            children: const <Widget>[
              CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xFFE7F0C5),
                foregroundColor: _green,
                child: Icon(Icons.emoji_people, size: 36),
              ),
              SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Pick Up',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                    ),
                    Text('Ambil di store tanpa antri',
                        style: TextStyle(fontSize: 17, color: _dark)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: <Widget>[
                  const CircleAvatar(
                    backgroundColor: Color(0xFFF0F3D8),
                    foregroundColor: _green,
                    child: Icon(Icons.storefront),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          controller.store.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          '${controller.store.distanceKm.toStringAsFixed(1)} km  •  Terdekat',
                          style: const TextStyle(
                            color: _green,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, size: 34),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product, required this.onAdd});

  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(product.backgroundColor),
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: AssetImage('assets/images/hero_coffee.png'),
                fit: BoxFit.cover,
                opacity: 0.32,
              ),
            ),
            child: Stack(
              children: <Widget>[
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: <Widget>[
                        const Icon(Icons.star, color: Color(0xFFB85C37), size: 18),
                        const SizedBox(width: 4),
                        Text(
                          product.badge,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 78,
                    height: 112,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.local_cafe, color: _green, size: 54),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(product.category, style: const TextStyle(color: _muted, fontSize: 16)),
        const SizedBox(height: 6),
        Text(
          product.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                rupiah(product.price),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
            ),
            IconButton.filled(
              onPressed: onAdd,
              style: IconButton.styleFrom(backgroundColor: _green),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}

class _CartBar extends StatelessWidget {
  const _CartBar({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CheckoutPage(controller: controller),
        ),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: _green,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              'Cek Keranjang (${controller.cartQuantity} produk)',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
          ),
          Text(
            rupiah(controller.total),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 17,
            backgroundColor: Colors.white,
            foregroundColor: _green,
            child: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

class _CheckoutItem extends StatelessWidget {
  const _CheckoutItem({required this.item, required this.controller});

  final CartItem item;
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(item.product.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(item.size, style: const TextStyle(color: _muted, fontSize: 16)),
              const SizedBox(height: 28),
              Text(rupiah(item.product.price),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Column(
          children: <Widget>[
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: Color(item.product.backgroundColor),
                borderRadius: BorderRadius.circular(8),
                image: const DecorationImage(
                  image: AssetImage('assets/images/hero_coffee.png'),
                  fit: BoxFit.cover,
                  opacity: 0.35,
                ),
              ),
              child: const Icon(Icons.local_cafe, color: _green, size: 34),
            ),
            const SizedBox(height: 28),
            Row(
              children: <Widget>[
                IconButton(
                  onPressed: () => controller.decrement(item.product),
                  icon: const Icon(Icons.remove),
                ),
                Text('${item.quantity}',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                IconButton(
                  onPressed: () => controller.addProduct(item.product),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _VoucherCard extends StatelessWidget {
  const _VoucherCard({required this.voucher});

  final Voucher voucher;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    voucher.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                const CircleAvatar(
                  backgroundColor: Color(0xFFE6F4EF),
                  foregroundColor: _green,
                  child: Icon(Icons.percent),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(voucher.subtitle, style: const TextStyle(color: _muted)),
            const Divider(height: 28, color: Color(0xFFEAEAEA)),
            Row(
              children: <Widget>[
                Expanded(child: Text('Berlaku Hingga\n${voucher.expiredAt}')),
                Expanded(child: Text('Min Transaksi\n${voucher.minimumSpend}')),
                FilledButton(onPressed: () {}, child: const Text('Pakai')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _VoucherMini extends StatelessWidget {
  const _VoucherMini({required this.voucher});

  final Voucher voucher;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      leading: const Icon(Icons.local_offer, color: _green),
      title: Text(voucher.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}

class _StoreLine extends StatelessWidget {
  const _StoreLine({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const CircleAvatar(
          backgroundColor: Color(0xFFF0F3D8),
          foregroundColor: _green,
          child: Icon(Icons.storefront),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(controller.store.name,
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
              Text('${controller.store.distanceKm.toStringAsFixed(1)} km dari lokasimu',
                  style: const TextStyle(color: _muted, fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}

class _BusyBanner extends StatelessWidget {
  const _BusyBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4D8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: <Widget>[
          Icon(Icons.info_outline),
          SizedBox(width: 12),
          Expanded(child: Text('Store ini sedang melayani banyak pesanan')),
        ],
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips();

  @override
  Widget build(BuildContext context) {
    const categories = <String>[
      'Sunny Burst',
      'Bundle',
      'Signature',
      'Coffee',
      'Non Coffee',
    ];

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: categories.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          if (index == 0) {
            return FilterChip(
              selected: true,
              onSelected: (_) {},
              avatar: const Icon(Icons.star, color: Color(0xFFFFD84A)),
              label: const Text(''),
            );
          }

          return FilterChip(
            onSelected: (_) {},
            label: Text(categories[index - 1]),
          );
        },
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color == const Color(0xFFF7FAE9) ? _green : const Color(0xFFB8794B)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title,
                style: TextStyle(
                  color: color == const Color(0xFFF7FAE9) ? _green : const Color(0xFF9C4F32),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                )),
            const SizedBox(height: 12),
            Text(subtitle, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.bottomRight,
              child: Icon(icon, color: _green, size: 42),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: <Widget>[
            Icon(icon, color: _green, size: 54),
            const SizedBox(height: 16),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }
}

class _PointCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: const <Widget>[
            _Pill(label: '5 Poin'),
            Spacer(),
            Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAE9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFB3BC82)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.spa, color: _green),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: _green,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(
        count,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: index == active ? _green : const Color(0xFFC7D0BA),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.text, required this.active});

  final String text;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          text,
          style: TextStyle(
            color: active ? _green : _muted,
            fontSize: 18,
            fontWeight: active ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 90,
          height: 3,
          color: active ? _green : Colors.transparent,
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF07975F),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const <Widget>[
          CircleAvatar(radius: 42, backgroundColor: Colors.white),
          SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('SEANDY ADRYAN',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Text('+6285179939024',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.white, size: 34),
        ],
      ),
    );
  }
}

class _ReferralCard extends StatelessWidget {
  const _ReferralCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        minVerticalPadding: 18,
        leading: const Icon(Icons.diversity_3, color: _green, size: 42),
        title: const Text(
          'Share the Sip',
          style: TextStyle(color: _green, fontSize: 20, fontWeight: FontWeight.w900),
        ),
        subtitle: const Text('Bagikan kode referral, dapatkan hadiah'),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: const TextStyle(fontSize: 20)),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}

class _Social extends StatelessWidget {
  const _Social({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
        backgroundColor: color,
        foregroundColor: Colors.white,
        child: Icon(icon),
      ),
    );
  }
}

String rupiah(int amount) {
  final value = amount.toString();
  final buffer = StringBuffer();
  for (var index = 0; index < value.length; index++) {
    final reverseIndex = value.length - index;
    buffer.write(value[index]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp $buffer';
}
