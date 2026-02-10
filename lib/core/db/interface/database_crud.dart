import 'package:inventory_manangement_app/core/db/util/database_interface.dart';

abstract class SqlDatabaseCrud <D,M,MP>{
  final DataStore<D> store;
   final String tableName;
  SqlDatabaseCrud({required this.store, required this.tableName});
  Future<List<M>> find([int limit=1,int offset=20]);
  Future<M?> get(int id);
  Future<M?> create(MP values);
  Future<M?> update(int id,MP values);
  Future<M?> delete();
  D get database=>store.database!;
}