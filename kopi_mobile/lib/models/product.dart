class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.badge,
    required this.backgroundColor,
  });

  final int id;
  final String name;
  final String category;
  final int price;
  final String badge;
  final int backgroundColor;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '-',
      category: json['category'] as String? ?? 'Coffee',
      price: json['price'] as int? ?? 0,
      badge: json['badge'] as String? ?? '',
      backgroundColor: json['background_color'] as int? ?? 0xFFE7F3DF,
    );
  }
}
