import 'package:inventory_manangement_app/core/db/imp/sqlite_database.dart';
import 'package:inventory_manangement_app/core/db/interface/const.dart';
import 'package:inventory_manangement_app/core/db/interface/database_crud.dart';
import 'package:inventory_manangement_app/core/db/util/database_interface.dart';
import 'package:inventory_manangement_app/repo/category_entity.dart';
import 'package:sqflite/sqflite.dart';

class SqlCategoryRepo implements SqlDatabaseCrud<Database,Category,CategoryParams>{
  @override
  final DataStore<Database> store;
  final String tableName;
  SqlCategoryRepo(this.store):tableName=categoryTb;

  @override
  Future<Category?> create(CategoryParams values) async{
    final map=values.toJson();
    map.addEntries({MapEntry("created_at", DateTime.now().toIso8601String())});
   final result= await database.rawQuery("""
   insert into "$tableName"(${map.keys.join(",")}) values (${map.values.map((e)=>"'$e'").join(",")}) returning *;
   """);
   if(result.isEmpty){
     return null;
   }
   return Category.fromJson(result.first);
  }

  @override
  Future<Category?> delete() {
    // TODO: implement delete
    throw UnimplementedError();
  }



  @override
  Future<Category?> update(int id,CategoryParams parmas) async{
   final payload=parmas.toUpdate();
   payload.addEntries({MapEntry("updated_at", DateTime.now().toIso8601String())});
   final dataset=payload.keys.map((column){
     return "$column='${payload[column]}'";}).join(",");
   final result= await database.rawQuery("""
   update "$tableName" set $dataset
    where id='$id'  returning *;
   """);

     return Category.fromJson(result.first);
  }

  @override
  // TODO: implement database
  Database get database => store.database!;

  @override
  Future<Category?> get(int? id)async {
    final insertedId = await database.rawQuery(
       """select * from "$tableName" where id=$id limit 1 """);
    if (insertedId.isEmpty) {
      return null;
    }
    return Category.fromJson(insertedId.first);
  }

  @override
  Future<List<Category>> find([int offset = 0, int limit = 20])async {
  final result= await database.rawQuery("""
  select * from "$tableName" limit $offset ,$limit
  """);
  if(result.isEmpty)return[];
  return result.map((e) => Category.fromJson(e)).toList();
  }






}