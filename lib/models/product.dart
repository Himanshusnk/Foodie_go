class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.category,
    required this.isBestSeller,
  });

  final int id;
  final String name;
  final double price;
  final String imagePath;
  final String category;
  final bool isBestSeller;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      imagePath: json['image_path'] as String,
      category: json['category'] as String? ?? 'General',
      isBestSeller: json['is_best_seller'] as bool? ?? false,
    );
  }
}
