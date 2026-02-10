import 'package:inventory_manangement_app/core/db/interface/table.dart';

String toSqlQuery(TableProperties property) {
  if (property is TableColumn) {
    return "${property.name} ${property.type} ${property.options},";
  }

  if (property is TableForeignKey) {
    return "foreign key (${property.fColumn}) references ${property.table}(${property.tbColumn})";
  }

  throw UnimplementedError();
}
