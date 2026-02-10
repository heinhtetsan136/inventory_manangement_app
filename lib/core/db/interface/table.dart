abstract class TableProperties{
  String toQuery();
}
class TableForeignKey implements TableProperties{
  final String fColumn;
  final String table;
  final String tbColumn;
  TableForeignKey(
      {required this.fColumn, required this.table, required this.tbColumn});
  @override
  String toQuery() {
    return "foreign key($fColumn) references $table($tbColumn)";
  }

}
class TableColumn implements TableProperties{
  final String name;
  final String type;
  final String options;
  const TableColumn({required this.name, required this.type,this.options="" }) ;
  @override
  String toQuery() {
    return "$name $type $options";
  }
}