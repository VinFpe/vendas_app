import 'package:sqflite/sqflite.dart';
import 'package:vendas_app/src/data/database/app_database.dart';
import 'package:vendas_app/src/models/product_model.dart';
import 'product_local_datasource.dart';

class ProductSqliteLocalDatasource implements ProductLocalDatasource {
  final AppDatabase _appDatabase;

  ProductSqliteLocalDatasource([AppDatabase? appDatabase])
      : _appDatabase = appDatabase ?? AppDatabase.instance;

  @override
  Future<List<ProductModel>> getAll() async {
    final Database database = await _appDatabase.database;
    final rows = await database.query('products', orderBy: 'name');
    return rows.map((row) => productFromMap(row)).toList();
  }

  @override
  Future<void> add(ProductModel product) async {
    final Database database = await _appDatabase.database;
    await database.insert('products', productToMap(product));
  }

  @override
  Future<void> update(ProductModel product) async {
    final Database database = await _appDatabase.database;
    await database.update(
      'products',
      productToMap(product),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  @override
  Future<void> delete(String id) async {
    final Database database = await _appDatabase.database;
    await database.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
