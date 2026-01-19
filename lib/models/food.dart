import 'package:kc_app/models/food_category.dart';

class Food {
  final int? id;
  final String name;
  final String description;
  final FoodCategory category;
  final double price;

  Food({
    this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category.toMap(),
      'price': price,
    };
  }

  factory Food.fromMap(Map<String, dynamic> json) {
    return Food(
      id: json['id']?.toInt() ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? '',
    );
  }
}
