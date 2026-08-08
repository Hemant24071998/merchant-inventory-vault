import 'package:hive_ce_flutter/hive_ce_flutter.dart';

// unit.dart import

import 'unit.dart';

// Here we design product model to make it hive compatible so that its based on product data
// now how to make it so that hive understand this we use type adapter.
@HiveType(typeId: 0)
class Product {
  final int id;
  final int quantity;
  final String name;
  final String category;
  final Unit unit;
  final double costPrice;
  final double sellingPrice;
  final int minimumStock;

  Product({
    required this.id,
    required this.quantity,
    required this.name,
    required this.category,
    required this.costPrice,
    required this.minimumStock,
    required this.sellingPrice,
    required this.unit,
  });
}
