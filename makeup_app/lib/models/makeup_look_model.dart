class MakeupLook {
  final String id;
  final String name;
  final String occasion; // e.g., 'work', 'shopping', 'weekend', 'gym'
  final String lookImageUrl; // Main makeup look photo
  final String description;
  final List<ProductUsed> productsUsed;
  final String difficulty; // 'Easy', 'Medium', 'Hard'
  final int durationMinutes;
  final String tutorial; // Step by step instructions

  MakeupLook({
    required this.id,
    required this.name,
    required this.occasion,
    required this.lookImageUrl,
    required this.description,
    required this.productsUsed,
    required this.difficulty,
    required this.durationMinutes,
    required this.tutorial,
  });

  // Convert to JSON for API transport
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'occasion': occasion,
      'lookImageUrl': lookImageUrl,
      'description': description,
      'productsUsed': productsUsed.map((p) => p.toJson()).toList(),
      'difficulty': difficulty,
      'durationMinutes': durationMinutes,
      'tutorial': tutorial,
    };
  }

  // Create from JSON
  factory MakeupLook.fromJson(Map<String, dynamic> json) {
    return MakeupLook(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      occasion: json['occasion'] ?? '',
      lookImageUrl: json['lookImageUrl'] ?? '',
      description: json['description'] ?? '',
      productsUsed: (json['productsUsed'] as List?)
              ?.map((p) => ProductUsed.fromJson(p))
              .toList() ??
          [],
      difficulty: json['difficulty'] ?? 'Medium',
      durationMinutes: json['durationMinutes'] ?? 15,
      tutorial: json['tutorial'] ?? '',
    );
  }
}

class ProductUsed {
  final String productName;
  final String brand;
  final String category; // Eyes, Lips, Face, etc.
  final String color;
  final String productImageUrl;

  ProductUsed({
    required this.productName,
    required this.brand,
    required this.category,
    required this.color,
    required this.productImageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'brand': brand,
      'category': category,
      'color': color,
      'productImageUrl': productImageUrl,
    };
  }

  factory ProductUsed.fromJson(Map<String, dynamic> json) {
    return ProductUsed(
      productName: json['productName'] ?? '',
      brand: json['brand'] ?? '',
      category: json['category'] ?? '',
      color: json['color'] ?? '',
      productImageUrl: json['productImageUrl'] ?? '',
    );
  }
}
