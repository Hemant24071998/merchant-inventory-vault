import 'package:hive_ce/hive.dart';

// unit.dart import

part 'product.g.dart';

// Here we design product model to maske it hive compatible so that its based on product data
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
  @HiveField(12)
  final String? imageUrl;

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
    this.imageUrl,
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

@HiveType(typeId: 2)
enum Unit {
  // Weight
  @HiveField(0)
  kg,

  @HiveField(1)
  pieces,

  @HiveField(2)
  litres,

  @HiveField(3)
  grams,

  @HiveField(4)
  milligrams,

  // Volume
  @HiveField(5)
  millilitres,

  // Commercial packaging
  @HiveField(6)
  pack,

  @HiveField(7)
  box,

  @HiveField(8)
  carton,

  @HiveField(9)
  bottle,

  @HiveField(10)
  bag,

  @HiveField(11)
  pair,

  @HiveField(12)
  set,

  @HiveField(13)
  roll,

  @HiveField(14)
  dozen,
}

// Unit display labels
extension UnitDisplayName on Unit {
  String get displayName {
    switch (this) {
      case Unit.kg:
        return 'Kilogram (kg)';
      case Unit.pieces:
        return 'Pieces (pcs)';
      case Unit.litres:
        return 'Litre (L)';
      case Unit.grams:
        return 'Gram (g)';
      case Unit.milligrams:
        return 'Milligram (mg)';
      case Unit.millilitres:
        return 'Millilitre (mL)';
      case Unit.pack:
        return 'Pack';
      case Unit.box:
        return 'Box';
      case Unit.carton:
        return 'Carton';
      case Unit.bottle:
        return 'Bottle';
      case Unit.bag:
        return 'Bag';
      case Unit.pair:
        return 'Pair';
      case Unit.set:
        return 'Set';
      case Unit.roll:
        return 'Roll';
      case Unit.dozen:
        return 'Dozen';
    }
  }
}
