import 'package:kc_app/models/base.dart';
import 'package:kc_app/services/database_service.dart';
import 'package:sqflite/sqflite.dart';

abstract class BaseRepository<T extends BaseModel> {
  final DatabaseService _dbService = DatabaseService();
  Future<Database> get _db async => await _dbService.database;

  String get tableName;

  T fromMap(Map<String, dynamic> map);

  Future<bool> insert(T model) async {
    final result = await (await _db).insert(
      tableName,
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return result > 0;
  }

  Future<T?> getById(int id) async {
    final results = await (await _db).query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    return results.isNotEmpty ? fromMap(results.first) : null;
  }

  Future<List<T>> getAll() async {
    final results = await (await _db).query(tableName);
    return results.map(fromMap).toList();
  }

  Future<bool> update(T model) async {
    final results = await (await _db).update(
      tableName,
      model.toMap(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
    return results > 0;
  }

  Future<bool> delete(int id) async {
    final results = await (await _db).delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    return results > 0;
  }
}
