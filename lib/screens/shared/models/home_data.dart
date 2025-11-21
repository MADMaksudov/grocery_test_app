import 'category.dart';
import 'product.dart';

class HomeData {
  HomeData({
    required this.slider,
    required this.exclusive,
    required this.best,
    required this.categories,
  });

  final List<String> slider;
  final List<Product> exclusive;
  final List<Product> best;
  final List<Category> categories;

  factory HomeData.fromJson(Map<String, dynamic> json) {
    try {
      // Safely parse slider
      List<String> slider = [];
      if (json['slider'] is List) {
        slider = (json['slider'] as List)
            .map((e) => e?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList();
      }

      // Safely parse exclusive products
      List<Product> exclusive = [];
      if (json['exclusive'] is List) {
        exclusive = (json['exclusive'] as List)
            .whereType<Map<String, dynamic>>()
            .map((e) {
              try {
                return Product.fromJson(e);
              } catch (e) {
                print('Error parsing exclusive product: $e');
                return null;
              }
            })
            .whereType<Product>()
            .toList();
      }

      // Safely parse best products
      List<Product> best = [];
      if (json['best'] is List) {
        best = (json['best'] as List)
            .whereType<Map<String, dynamic>>()
            .map((e) {
              try {
                return Product.fromJson(e);
              } catch (e) {
                print('Error parsing best product: $e');
                return null;
              }
            })
            .whereType<Product>()
            .toList();
      }

      // Safely parse categories
      List<Category> categories = [];
      if (json['category'] is List) {
        categories = (json['category'] as List)
            .whereType<Map<String, dynamic>>()
            .map((e) {
              try {
                return Category.fromJson(e);
              } catch (e) {
                print('Error parsing category: $e');
                return null;
              }
            })
            .whereType<Category>()
            .toList();
      }

      return HomeData(
        slider: slider,
        exclusive: exclusive,
        best: best,
        categories: categories,
      );
    } catch (e) {
      print('Error parsing HomeData: $e');
      // Return empty HomeData instead of crashing
      return HomeData(
        slider: [],
        exclusive: [],
        best: [],
        categories: [],
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'slider': slider,
      'exclusive': exclusive.map((e) => e.toJson()).toList(),
      'best': best.map((e) => e.toJson()).toList(),
      'category': categories.map((e) => e.toJson()).toList(),
    };
  }
}

