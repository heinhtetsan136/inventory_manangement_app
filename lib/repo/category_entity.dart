import 'dart:convert';

import 'package:inventory_manangement_app/core/db/interface/crud_model.dart';

class Category  {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Category(
      {required this.id, required this.name, required this.createdAt, this.updatedAt});

  factory Category.fromJson(Map<String, dynamic> json){
    return Category(
      id: int.parse(json["id"].toString()),
      name: json["name"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }
 @override
  String toString() {
    // TODO: implement toString
    return json.encode(toJson());
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
    };
  }
}
class CategoryParams extends DatabaseModel{
  final String name;
  CategoryParams._({required this.name});
  factory CategoryParams({required String name}){
    return CategoryParams._(name: name);
  }
  factory CategoryParams.update(String? name){
    return CategoryParams._(name: name??"");
  }
  @override
  Map<String, dynamic> toJson() {
   return {
     "name":name,

   };
  }

  @override
  Map<String, dynamic> toCreate() {
 return {"name":name,
 };
  }

  @override
  Map<String, dynamic> toUpdate() {
final Map<String,dynamic> data={};
if(name.isNotEmpty) data["name"]=name;
return data;
  }
}