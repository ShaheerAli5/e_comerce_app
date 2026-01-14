class Product {
  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double originalPrice;
  final double rating;
  final int reviewsCount;
  final String imageUrl;
  final List<String> sizes;
  final List<String> colors;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewsCount,
    required this.imageUrl,
    required this.sizes,
    required this.colors,
  });

  double get discountPercentage {
    if (originalPrice > price) {
      return ((originalPrice - price) / originalPrice * 100).roundToDouble();
    }
    return 0;
  }
}

