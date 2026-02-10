import 'dart:developer';
import 'dart:io';

import 'package:inventory_manangement_app/core/db/interface/const.dart';
import 'package:inventory_manangement_app/core/db/util/database_interface.dart';
import 'package:inventory_manangement_app/core/db/interface/table.dart';
import 'package:inventory_manangement_app/core/db/util/sql_util.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class SqliteDatabase  extends DataStore<Database
>{
  final String dbName;
  final int? version;
 @override
 Database? database;

  SqliteDatabase._(
      this.dbName,

      this.version,


      );

  static final Map<String,SqliteDatabase> _instances={};
  static SqliteDatabase newInstate(String dbName,int version){
    _instances[dbName]??=SqliteDatabase._(dbName,version);
    return _instances[dbName]!;
  }
  @override
  Future<void> close() {
    // TODO: implement close
    throw UnimplementedError();
  }

  @override
  Future<void> connect() async{
    if(database!=null){
      return;
    }

    final Directory doc=await getApplicationDocumentsDirectory();
    final File dbFile=File("${doc.path}/$dbName");
    if(!(await dbFile.exists())){
      await dbFile.create();
    }
    database=await openDatabase(dbFile.path,
    version: version,
    onCreate: (db,_)async{
      await onUp(db);
    },
    onDowngrade: (db,_,__)async{
      await onDown(db);
    }
    );


  }

  @override
  Future<void> onDown([Database? db])async {
    if(db==null){
      assert (database!=null);
    }
    await Future.wait(tableNames.reversed.map((e){
      return database!.execute("""drop table if exists "$e"    """);
    }));
  print(" deleted");
  }

  @override
  Future<void> onUp([Database? db])async {
   if(db==null){
     assert (database!=null);
   }
   Future.wait(tableNames.map((tableNames){
     String query=""" Create table if not exists  "${tableNames}"(id integer primary key autoincrement,
     created_at text not null,
      updated_at text,
     
       """;
     for(TableProperties columns in tableColumns[tableNames]??[]){
       query += toSqlQuery(columns);
     }
     query =query.replaceFirst(",","",query.length-2);
     query +=")";
     return (db ?? database)!.execute(query);
   }));
   print("object created");



  }

}
