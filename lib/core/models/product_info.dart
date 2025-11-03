// =========================================================
// lib/models/product.dart - Product data model
// =========================================================
class Product {
  final String name;
  final String category;
  final String description;
  final List<String> imageUrls;
  final String? videoUrl; // Optional video URL
  final Map<String, String> specifications;
  final List<String> features; // New field for features
  final String? tag; // New field for tags like 'PREMIUM'

  Product({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrls,
    this.videoUrl,
    required this.specifications,
    required this.features,
    this.tag,
  });
}
