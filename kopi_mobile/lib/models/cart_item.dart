import 'product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.size,
    required this.quantity,
  });

  final Product product;
  final String size;
  final int quantity;

  int get subtotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }
}
