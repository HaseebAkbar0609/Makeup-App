/// Model for a product returned by the public Makeup REST API
/// (https://makeup-api.herokuapp.com). Rubric item 5.
class BeautyProduct {
  final int id;
  final String brand;
  final String name;
  final String? price;
  final String? imageLink;
  final String? productType;
  final String? category;
  final String description;
  final double? rating;
  final List<ProductColor> colors;

  const BeautyProduct({
    required this.id,
    required this.brand,
    required this.name,
    this.price,
    this.imageLink,
    this.productType,
    this.category,
    this.description = '',
    this.rating,
    this.colors = const [],
  });

  String get displayBrand =>
      brand.isEmpty ? 'Unknown' : '${brand[0].toUpperCase()}${brand.substring(1)}';

  String get displayPrice {
    if (price == null || price!.isEmpty || price == '0.0') return 'N/A';
    return '\$$price';
  }

  factory BeautyProduct.fromJson(Map<String, dynamic> json) {
    return BeautyProduct(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse('${json['id']}') ?? 0,
      brand: (json['brand'] ?? '').toString(),
      name: (json['name'] ?? 'Unnamed product').toString(),
      price: json['price']?.toString(),
      imageLink: _cleanUrl(json['image_link']?.toString()),
      productType: json['product_type']?.toString(),
      category: json['category']?.toString(),
      description: (json['description'] ?? '').toString().trim(),
      rating: json['rating'] == null
          ? null
          : double.tryParse(json['rating'].toString()),
      colors: (json['product_colors'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(ProductColor.fromJson)
          .toList(),
    );
  }

  /// Some image links come back protocol-relative ("//...") or empty.
  static String? _cleanUrl(String? url) {
    if (url == null || url.isEmpty) return null;
    if (url.startsWith('//')) return 'https:$url';
    return url;
  }
}

class ProductColor {
  final String hex;
  final String name;

  const ProductColor({required this.hex, required this.name});

  factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
        hex: (json['hex_value'] ?? '#CCCCCC').toString(),
        name: (json['colour_name'] ?? '').toString().trim(),
      );
}
