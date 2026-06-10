import 'package:flutter/foundation.dart';

import '../models/app_data.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/store.dart';
import '../models/voucher.dart';
import '../services/api_service.dart';

class AppController extends ChangeNotifier {
  AppController({ApiService? apiService})
      : apiService = apiService ?? ApiService();

  final ApiService apiService;

  bool showOnboarding = true;
  bool isLoading = false;
  int selectedTab = 0;
  String? message;

  Store store = AppData.sample().store;
  List<Product> products = AppData.sample().products;
  List<Voucher> vouchers = AppData.sample().vouchers;
  final List<CartItem> cart = <CartItem>[];
  bool needShoppingBag = false;

  int get cartQuantity =>
      cart.fold(0, (total, item) => total + item.quantity);

  int get subtotal => cart.fold(0, (total, item) => total + item.subtotal);

  int get total => subtotal + (needShoppingBag ? 3000 : 0);

  CartItem? get firstCartItem => cart.isEmpty ? null : cart.first;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await apiService.fetchHome();
      store = data.store;
      products = data.products;
      vouchers = data.vouchers;
      message = null;
    } catch (_) {
      final data = AppData.sample();
      store = data.store;
      products = data.products;
      vouchers = data.vouchers;
      message = 'Data contoh ditampilkan sampai backend tersambung.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void skipOnboarding() {
    showOnboarding = false;
    notifyListeners();
  }

  void changeTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  void addProduct(Product product) {
    final index = cart.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      cart.add(CartItem(product: product, size: 'Large Ice', quantity: 1));
    } else {
      cart[index] = cart[index].copyWith(quantity: cart[index].quantity + 1);
    }

    notifyListeners();
  }

  void decrement(Product product) {
    final index = cart.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      return;
    }

    final current = cart[index];
    if (current.quantity <= 1) {
      cart.removeAt(index);
    } else {
      cart[index] = current.copyWith(quantity: current.quantity - 1);
    }

    notifyListeners();
  }

  void toggleBag(bool value) {
    needShoppingBag = value;
    notifyListeners();
  }
}
