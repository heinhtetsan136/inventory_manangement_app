import 'package:inventory_manangement_app/core/db/interface/table.dart';

abstract class DataStore<D>{
late final D? database;

  Future<void> connect();
  Future<void> close();
  Future<void> onUp([D db]);
  Future<void> onDown([D db]);
}

