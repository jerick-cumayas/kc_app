import 'dart:convert';

import 'package:kc_app/constants/fields/food_category_fields.dart';
import 'package:kc_app/models/base.dart';

class FoodCategory extends BaseModel {
  final String name;
  final String description;
  String? createDate;
  String? updateDate;

  FoodCategory({
    int? id,
    required this.name,
    required this.description,
    this.createDate,
    this.updateDate,
  }) {
    this.id = id;
  }

  @override
  Map<String, dynamic> toMap() => {
    FoodCategoryFields.id: id,
    FoodCategoryFields.name: name,
    FoodCategoryFields.description: description,
    FoodCategoryFields.createDate: createDate,
    FoodCategoryFields.updateDate: updateDate,
  };

  String toJson() => json.encode(toMap());

  FoodCategory copyWith({
    int? id,
    String? name,
    String? description,
    String? createDate,
    String? updateDate,
  }) {
    return FoodCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createDate: createDate ?? this.createDate,
      updateDate: updateDate ?? this.updateDate,
    );
  }

  factory FoodCategory.fromMap(Map<String, dynamic> json) {
    return FoodCategory(
      id: json[FoodCategoryFields.id]?.toInt() ?? 0,
      name: json[FoodCategoryFields.name] ?? '',
      description: json[FoodCategoryFields.description] ?? '',
      createDate: json[FoodCategoryFields.createDate] ?? '',
      updateDate: json[FoodCategoryFields.updateDate] ?? '',
    );
  }

  factory FoodCategory.fromDbMap(Map<String, dynamic> row) {
    return FoodCategory.fromMap(FoodCategoryFields.extractDbMap(row));
  }
}
