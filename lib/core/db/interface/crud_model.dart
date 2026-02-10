abstract class DatabaseModel{
  Map<String,dynamic> toCreate();
  Map<String ,dynamic> toUpdate();
  Map<String,dynamic> toJson();
  String toString();
}