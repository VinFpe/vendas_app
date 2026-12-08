import 'package:sqflite/sqflite.dart';
import 'package:vendas_app/src/data/database/app_database.dart';
import 'package:vendas_app/src/models/category_model.dart';
import 'category_local_datasource.dart';

class CategorySqliteLocalDatasource implements CategoryLocalDatasource {
  final AppDatabase _appDatabase;

  CategorySqliteLocalDatasource([AppDatabase? appDatabase])
      : _appDatabase = appDatabase ?? AppDatabase.instance;

  @override
  Future<List<CategoryModel>> getAll() async {
    final Database database = await _appDatabase.database;
    final rows = await database.query('categories', orderBy: 'name');
    return rows.map((row) => categoryFromMap(row)).toList();
  }

  @override
  Future<void> add(CategoryModel category) async {
    final Database database = await _appDatabase.database;
    await database.insert('categories', categoryToMap(category));
  }

  @override
  Future<void> update(CategoryModel category) async {
    final Database database = await _appDatabase.database;
    await database.update(
      'categories',
      categoryToMap(category),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  @override
  Future<void> delete(String id) async {
    final Database database = await _appDatabase.database;
    await database.delete('categories', where: 'id = ?', whereArgs: [id]);
  }
}
