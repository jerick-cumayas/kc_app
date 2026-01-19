import 'dart:convert';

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
    'id': id,
    'name': name,
    'description': description,
    'create_date': createDate,
    'update_date': updateDate,
  };

  String toJson() => json.encode(toMap());

  factory FoodCategory.fromMap(Map<String, dynamic> json) {
    return FoodCategory(
      id: json['id']?.toInt() ?? 0,
      name: json['name'],
      description: json['description'],
      createDate: json['create_date'],
      updateDate: json['update_date'],
    );
  }
}
