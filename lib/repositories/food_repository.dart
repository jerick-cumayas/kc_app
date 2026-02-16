import 'package:kc_app/constants/fields/food_category_fields.dart';
import 'package:kc_app/constants/fields/food_fields.dart';
import 'package:kc_app/models/food.dart';
import 'package:kc_app/repositories/base_repository.dart';

class FoodRepository extends BaseRepository<Food> {
  @override
  String get tableName => 'foods';

  @override
  fromMap(Map<String, dynamic> map) {
    return Food.fromMap(map);
  }

  @override
  Future<List<Food>> getAll() async {
    final query =
        '''
      SELECT
        ${[...FoodFields.selectAsDb, ...FoodCategoryFields.selectAsDb].join(',\n    ')}
      FROM ${FoodFields.tableName}
      LEFT JOIN ${FoodCategoryFields.tableName}
        ON ${FoodCategoryFields.tableName}.id = ${FoodFields.tableName}.category_id
    ''';

    final rows = await (await db).rawQuery(query);

    return rows.map(Food.fromDbMap).toList();
  }
}
