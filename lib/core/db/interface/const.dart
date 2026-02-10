import 'package:inventory_manangement_app/core/db/interface/table.dart';

const String categoryTb="categories",productTb="products",valueTb="values",variantTb="variants",
    variantPropertiesTb="variant_properties",
    optionTb="options",
    inventoryTb="inventory";
const List<String> tableNames=[categoryTb,productTb,valueTb,variantTb,variantPropertiesTb,inventoryTb];
const Map<String,List<TableProperties> > tableColumns={
  categoryTb: [
    const TableColumn(
      name: "name",
      type: "varchar",
      options: "not null unique",
    ),
    const TableColumn(
      name: "cover_photo",
      type: "varchar",
    )
  ],
  productTb: [
    const TableColumn(
      name: "cover_photo",
      type: "varchar",
    ),
    const TableColumn(
      name: "name",
      type: "varchar",
      options: "not null",
    ),
    const TableColumn(
      name: "category_id",
      type: "integer",
      options: "not null",
    ),
    const TableColumn(
      name: "barcode",
      type: "varchar",
    ),
  ],
  optionTb: [
    const TableColumn(
      name: "name",
      type: "varchar",
      options: "not null",
    ),
    const TableColumn(
      name: "product_id",
      type: "integer",
      options: "not null",
    )
  ],
  valueTb: [
    const TableColumn(
      name: "name",
      type: "varchar",
      options: "not null",
    ),
    const TableColumn(
      name: "option_id",
      type: "integer",
      options: "not null",
    )
  ],
  variantTb: [
    const TableColumn(
      name: "product_id",
      type: "integer",
      options: "not null",
    ),
    const TableColumn(
      name: "cover_photo",
      type: "varchar",
    ),
    const TableColumn(
      name: "sku",
      type: "varchar",
    ),
    const TableColumn(
      name: "price",
      type: "NUMERIC",
      options: "default 0",
    ),
    const TableColumn(
      name: "available",
      type: "NUMERIC",
      options: "default 0",
    ),
    const TableColumn(
      name: "on_hand",
      type: "NUMERIC",
      options: "default 0",
    ),
    const TableColumn(
      name: "damage",
      type: "NUMERIC",
      options: "default 0",
    ),
    const TableColumn(
      name: "lost",
      type: "NUMERIC",
      options: "default 0",
    ),
  ],
  variantPropertiesTb: [
    const TableColumn(
      name: "variant_id",
      type: "integer",
      options: "not null",
    ),
    const TableColumn(
      name: "value_id",
      type: "integer",
      options: "not null",
    )
  ],
  inventoryTb: [
    const TableColumn(
      name: "variant_id",
      type: "integer",
      options: "not null",
    ),
    const TableColumn(
      name: "reason",
      type: "text",
      options: "not null",
    ),
    const TableColumn(
      name: "quantity",
      type: "NUMERIC",
      options: "default 0",
    ),
    const TableColumn(
      name: "description",
      type: "text",
    )
  ]
};