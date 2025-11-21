class Product {
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.shortDescription,
    this.description,
    this.previewImage,
    this.images,
    this.categories,
    this.nutritions,
    this.regularPrice,
    this.discount,
    this.unit,
    this.imageUrl,
    this.nutritionInfo,
    this.category,
    this.isExclusive = false,
    this.isBestSeller = false,
  });

  final int id;
  final String name;
  final double price;
  final String? shortDescription;
  final String? description;
  final String? previewImage;
  final List<String>? images;
  final List<int>? categories;
  final List<Nutrition>? nutritions;
  final double? regularPrice; // Original price before discount
  final double? discount; // Discount percentage
  
  // Legacy fields for backward compatibility
  final String? unit;
  final String? imageUrl;
  final String? nutritionInfo;
  final String? category;
  final bool isExclusive;
  final bool isBestSeller;

  String get displayImage => previewImage ?? imageUrl ?? '';
  String get displayUnit {
    final unit = shortDescription ?? this.unit ?? '';
    // Remove "Price" word if present
    return unit;
  }
  String get displayDescription => description ?? '';
  
  bool get hasDiscount => discount != null && discount! > 0;
  double get discountPercentage => discount ?? 0.0;

  factory Product.fromJson(Map<String, dynamic> json) {
    final price = double.tryParse(json['price']?.toString() ?? '0') ?? 0.0;
    final regularPrice = json['regular_price'] != null
        ? double.tryParse(json['regular_price']?.toString() ?? '0')
        : null;
    
    double? discount;
    if (regularPrice != null && regularPrice > price) {
      discount = ((regularPrice - price) / regularPrice * 100);
    } else if (json['discount'] != null) {
      discount = double.tryParse(json['discount']?.toString() ?? '0');
    }
    
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: price,
      shortDescription: json['short_description'] as String?,
      description: json['description'] as String?,
      previewImage: json['preview_image'] as String?,
      images: json['images'] != null
          ? (json['images'] as List).map((e) => e.toString()).toList()
          : null,
      categories: json['categories'] != null
          ? (json['categories'] as List).map((e) => e as int).toList()
          : null,
      nutritions: json['nutritions'] != null
          ? (json['nutritions'] as List)
              .map((e) => Nutrition.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      regularPrice: regularPrice,
      discount: discount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price.toString(),
      'short_description': shortDescription,
      'description': description,
      'preview_image': previewImage,
      'images': images,
      'categories': categories,
      'nutritions': nutritions?.map((e) => e.toJson()).toList(),
    };
  }
}

class Nutrition {
  Nutrition({
    required this.name,
    required this.value,
  });

  final String name;
  final String value;

  factory Nutrition.fromJson(Map<String, dynamic> json) {
    return Nutrition(
      name: json['name'] as String,
      value: json['value'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'value': value,
    };
  }
}
