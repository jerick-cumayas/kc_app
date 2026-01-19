import 'package:kc_app/models/food_category.dart';
import 'package:kc_app/repositories/base_repository.dart';

class FoodCategoryRepository extends BaseRepository<FoodCategory> {
  @override
  String get tableName => 'food_categories';

  @override
  fromMap(Map<String, dynamic> map) {
    return FoodCategory.fromMap(map);
  }
}
