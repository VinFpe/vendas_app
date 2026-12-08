import 'package:sqflite/sqflite.dart';
import 'package:vendas_app/src/data/database/app_database.dart';
import 'package:vendas_app/src/models/client_model.dart';
import 'package:vendas_app/src/models/order_model.dart';
import 'package:vendas_app/src/models/product_model.dart';
import 'order_local_datasource.dart';

class OrderSqliteLocalDatasource implements OrderLocalDatasource {
  final AppDatabase _appDatabase;

  OrderSqliteLocalDatasource([AppDatabase? appDatabase])
      : _appDatabase = appDatabase ?? AppDatabase.instance;

  @override
  Future<List<OrderModel>> getAll() async {
    final Database database = await _appDatabase.database;
    final orderRows = await database.query('orders', orderBy: 'date DESC');
    final orders = <OrderModel>[];

    for (final orderRow in orderRows) {
      final itemRows = await database.query(
        'order_items',
        where: 'order_id = ?',
        whereArgs: [orderRow['id']],
      );

      final items = itemRows.map((row) {
        final price = (row['unit_price'] as num).toDouble();
        final product = ProductModel(
          id: row['product_id'] as String,
          name: row['product_name'] as String,
          price: price,
          imageUrl: row['image_url'] as String,
          category: row['category'] as String,
          isFavorite: row['is_favorite'] == 1,
        );
        return OrderItem(
          product: product,
          quantity: row['quantity'] as int,
          unitPrice: price,
        );
      }).toList();

      final client = ClientModel(
        id: orderRow['client_id'] as String,
        name: orderRow['client_name'] as String,
        email: orderRow['client_email'] as String,
        phone: orderRow['client_phone'] as String,
      );

      orders.add(OrderModel(
        id: orderRow['id'] as String,
        client: client,
        items: items,
        date: DateTime.fromMillisecondsSinceEpoch(orderRow['date'] as int),
      ));
    }

    return orders;
  }

  @override
  Future<void> add(OrderModel order) async {
    final Database database = await _appDatabase.database;
    await database.transaction((transaction) async {
      await transaction.insert('orders', _orderToMap(order));
      for (final item in order.items) {
        await transaction.insert('order_items', _itemToMap(order, item));
      }
    });
  }

  @override
  Future<void> update(OrderModel order) async {
    final Database database = await _appDatabase.database;
    await database.transaction((transaction) async {
      await transaction.update(
        'orders',
        _orderToMap(order),
        where: 'id = ?',
        whereArgs: [order.id],
      );
      await transaction.delete(
        'order_items',
        where: 'order_id = ?',
        whereArgs: [order.id],
      );
      for (final item in order.items) {
        await transaction.insert('order_items', _itemToMap(order, item));
      }
    });
  }

  @override
  Future<void> delete(String id) async {
    final Database database = await _appDatabase.database;
    await database.transaction((transaction) async {
      await transaction.delete(
        'order_items',
        where: 'order_id = ?',
        whereArgs: [id],
      );
      await transaction.delete('orders', where: 'id = ?', whereArgs: [id]);
    });
  }

  Map<String, Object?> _orderToMap(OrderModel order) {
    return {
      'id': order.id,
      'client_id': order.client.id,
      'client_name': order.client.name,
      'client_email': order.client.email,
      'client_phone': order.client.phone,
      'date': order.date.millisecondsSinceEpoch,
    };
  }

  Map<String, Object?> _itemToMap(OrderModel order, OrderItem item) {
    return {
      'order_id': order.id,
      'product_id': item.product.id,
      'product_name': item.product.name,
      'unit_price': item.unitPrice,
      'quantity': item.quantity,
      'image_url': item.product.imageUrl,
      'category': item.product.category,
      'is_favorite': item.product.isFavorite ? 1 : 0,
    };
  }
}
