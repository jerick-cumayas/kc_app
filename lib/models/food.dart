import 'package:kc_app/constants/fields/food_category_fields.dart';
import 'package:kc_app/constants/fields/food_fields.dart';
import 'package:kc_app/models/base.dart';
import 'package:kc_app/models/food_category.dart';

class Food extends BaseModel {
  final String name;
  final String description;
  final FoodCategory category;
  final double price;

  Food({
    int? id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
  }) {
    this.id = id;
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      FoodFields.id: id,
      FoodFields.name: name,
      FoodFields.description: description,
      FoodFields.categoryId: category.id,
      FoodFields.price: price,
    };
  }

  factory Food.fromMap(Map<String, dynamic> json) {
    final category = FoodCategory.fromDbMap(json);
    return Food(
      id: json[FoodFields.id]?.toInt() ?? 0,
      name: json[FoodFields.name] ?? '',
      description: json[FoodFields.description] ?? '',
      category: category,
      price: json[FoodFields.price] ?? 0.0,
    );
  }

  factory Food.fromDbMap(Map<String, dynamic> row) {
    final foodMap = FoodFields.extractDbMap(row);
    final categoryMap = FoodCategoryFields.extractDbMap(row);
    final category = FoodCategory.fromMap(categoryMap);

    return Food(
      id: foodMap[FoodFields.id]?.toInt() ?? 0,
      name: foodMap[FoodFields.name] ?? '',
      description: foodMap[FoodFields.description] ?? '',
      price: foodMap[FoodFields.price] ?? 0.0,
      category: category,
    );
  }

  Food copyWith({
    String? name,
    String? description,
    FoodCategory? category,
    double? price,
  }) {
    return Food(
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
    );
  }
}
