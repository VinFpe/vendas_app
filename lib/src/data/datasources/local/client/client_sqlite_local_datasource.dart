import 'package:sqflite/sqflite.dart';
import 'package:vendas_app/src/data/database/app_database.dart';
import 'package:vendas_app/src/models/client_model.dart';
import 'client_local_datasource.dart';

class ClientSqliteLocalDatasource implements ClientLocalDatasource {
  final AppDatabase _appDatabase;

  ClientSqliteLocalDatasource([AppDatabase? appDatabase])
      : _appDatabase = appDatabase ?? AppDatabase.instance;

  @override
  Future<List<ClientModel>> getAll() async {
    final Database database = await _appDatabase.database;
    final rows = await database.query('clients', orderBy: 'name');
    return rows.map((row) => clientFromMap(row)).toList();
  }

  @override
  Future<void> add(ClientModel client) async {
    final Database database = await _appDatabase.database;
    await database.insert('clients', clientToMap(client));
  }

  @override
  Future<void> update(ClientModel client) async {
    final Database database = await _appDatabase.database;
    await database.update(
      'clients',
      clientToMap(client),
      where: 'id = ?',
      whereArgs: [client.id],
    );
  }

  @override
  Future<void> delete(String id) async {
    final Database database = await _appDatabase.database;
    await database.delete('clients', where: 'id = ?', whereArgs: [id]);
  }
}
