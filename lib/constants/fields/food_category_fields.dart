class FoodCategoryFields {
  static const String tableName = 'food_categories';

  static const String id = 'id';
  static const String name = 'name';
  static const String description = 'description';
  static const String createDate = 'create_date';
  static const String updateDate = 'update_date';

  static const Map<String, String> dbFieldMap = {
    id: '${tableName}_$id',
    name: '${tableName}_$name',
    description: '${tableName}_$description',
    createDate: '${tableName}_$createDate',
    updateDate: '${tableName}_$updateDate',
  };

  static List<String> get selectAsDb => dbFieldMap.entries
      .map((e) => '$tableName.${e.key} AS ${e.value}')
      .toList();

  static Map<String, dynamic> extractDbMap(Map<String, dynamic> row) {
    return {for (final e in dbFieldMap.entries) e.key: row[e.value]};
  }
}
