class Category {
  final String id;
  final String name;
  final String imageUrl;
  final int productCount;
  final List<String> subCategories;

  const Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.productCount,
    this.subCategories = const [],
  });
}

class Brand {
  final String id;
  final String name;
  final String logoUrl;

  const Brand({
    required this.id,
    required this.name,
    required this.logoUrl,
  });
}
