import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'vendas_app.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE clients (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            email TEXT NOT NULL,
            phone TEXT NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE categories (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE products (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            price REAL NOT NULL,
            image_url TEXT NOT NULL,
            category TEXT NOT NULL,
            is_favorite INTEGER NOT NULL DEFAULT 0
          )
        ''');
        await database.execute('''
          CREATE TABLE orders (
            id TEXT PRIMARY KEY,
            client_id TEXT NOT NULL,
            client_name TEXT NOT NULL,
            client_email TEXT NOT NULL,
            client_phone TEXT NOT NULL,
            date INTEGER NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE order_items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            order_id TEXT NOT NULL,
            product_id TEXT NOT NULL,
            product_name TEXT NOT NULL,
            unit_price REAL NOT NULL,
            quantity INTEGER NOT NULL,
            image_url TEXT NOT NULL,
            category TEXT NOT NULL,
            is_favorite INTEGER NOT NULL
          )
        ''');

        // Mantém os dados de demonstração existentes, apenas na primeira execução.
        await database.insert('clients', {
          'id': 'sample-client-1',
          'name': 'João Silva',
          'email': 'joao.silva@example.com',
          'phone': '11999999999',
        });
        await database.insert('clients', {
          'id': 'sample-client-2',
          'name': 'Maria Souza',
          'email': 'maria.souza@example.com',
          'phone': '21988888888',
        });

        await database.insert('categories', {
          'id': 'sample-category-1',
          'name': 'Informática',
        });
        await database.insert('categories', {
          'id': 'sample-category-2',
          'name': 'Móveis',
        });
        await database.insert('categories', {
          'id': 'sample-category-3',
          'name': 'Geral',
        });

        final products = [
          {
            'id': 'sample-product-1',
            'name': 'Notebook',
            'price': 2500.0,
            'image_url': 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?q=80&w=600&auto=format&fit=crop',
            'category': 'Informática',
            'is_favorite': 0,
          },
          {
            'id': 'sample-product-2',
            'name': 'Cadeira',
            'price': 80.0,
            'image_url': 'https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?q=80&w=600&auto=format&fit=crop',
            'category': 'Móveis',
            'is_favorite': 0,
          },
          {
            'id': 'sample-product-3',
            'name': 'Teclado Mecânico',
            'price': 150.0,
            'image_url': 'https://images.unsplash.com/photo-1595225476474-87563907a212?q=80&w=600&auto=format&fit=crop',
            'category': 'Informática',
            'is_favorite': 0,
          },
          {
            'id': 'sample-product-4',
            'name': 'Monitor 24" Full HD',
            'price': 500.0,
            'image_url': 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=600&auto=format&fit=crop',
            'category': 'Informática',
            'is_favorite': 0,
          },
          {
            'id': 'sample-product-5',
            'name': 'Mouse Sem Fio',
            'price': 50.0,
            'image_url': 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?q=80&w=600&auto=format&fit=crop',
            'category': 'Informática',
            'is_favorite': 0,
          },
        ];
        for (final product in products) {
          await database.insert('products', product);
        }
      },
    );

    return _database!;
  }
}
