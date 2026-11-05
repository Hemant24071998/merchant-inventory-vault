import 'dart:ffi';

import 'package:hive_ce/hive.dart';

// unit.dart import

import 'unit.dart';
part 'product.g.dart';

// Here we design product model to make it hive compatible so that its based on product data
// now how to make it so that hive understand this we use type adapter.
//
@HiveType(typeId: 0)
class Product {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final int quantity;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String categoryId;
  @HiveField(4)
  final Unit unit;
  @HiveField(5)
  final double costPrice;
  @HiveField(6)
  final double sellingPrice;
  @HiveField(7)
  final String? supplier;
  @HiveField(8)
  final DateTime addedOn;
  @HiveField(9)
  final DateTime lastUpdated;
  @HiveField(10)
  final String? notes;
  @HiveField(11)
  final String? imagePath;

  Product({
    required this.id,
    required this.quantity,
    required this.name,
    required this.categoryId,
    required this.costPrice,
    this.supplier, // optional
    required this.addedOn,
    required this.lastUpdated,
    this.notes, // optional
    this.imagePath, // optional
    required this.sellingPrice,
    required this.unit,
  });
}
// for category

@HiveType(typeId: 1)
class Category {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String? description;
  @HiveField(3)
  final String iconName;
  Category({
    required this.id,
    required this.name,
    this.description,
    required this.iconName,
  });
}
