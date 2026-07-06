class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String imageUrl;
  final List<String> imageUrls;
  final double price;
  final double originalPrice;
  final double discountPercent;
  final double rating;
  final int reviewCount;
  final String model;
  final String description;
  final List<String> features;
  final Map<String, String> specifications;
  final bool inStock;
  final bool isFeatured;
  final bool isBestSeller;
  final bool isLatest;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.imageUrl,
    required this.imageUrls,
    required this.price,
    required this.originalPrice,
    required this.discountPercent,
    required this.rating,
    required this.reviewCount,
    required this.model,
    this.description = '',
    required this.features,
    required this.specifications,
    this.inStock = true,
    this.isFeatured = false,
    this.isBestSeller = false,
    this.isLatest = false,
  });

  String get formattedPrice => '₹${price.toStringAsFixed(0)}';
  String get formattedOriginalPrice => '₹${originalPrice.toStringAsFixed(0)}';
  String get discountLabel => '${discountPercent.toInt()}% OFF';
}
