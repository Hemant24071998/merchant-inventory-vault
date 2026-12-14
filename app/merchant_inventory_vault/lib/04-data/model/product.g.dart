// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final typeId = 0;

  @override
  Product read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Product(
      id: fields[0] as String,
      quantity: (fields[1] as num).toInt(),
      name: fields[2] as String,
      categoryId: fields[3] as String,
      costPrice: (fields[5] as num).toDouble(),
      supplier: fields[7] as String?,
      addedOn: fields[8] as DateTime,
      lastUpdated: fields[9] as DateTime,
      notes: fields[10] as String?,
      imagePath: fields[11] as String?,
      sellingPrice: (fields[6] as num).toDouble(),
      unit: fields[4] as Unit,
      imageUrl: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.quantity)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.categoryId)
      ..writeByte(4)
      ..write(obj.unit)
      ..writeByte(5)
      ..write(obj.costPrice)
      ..writeByte(6)
      ..write(obj.sellingPrice)
      ..writeByte(7)
      ..write(obj.supplier)
      ..writeByte(8)
      ..write(obj.addedOn)
      ..writeByte(9)
      ..write(obj.lastUpdated)
      ..writeByte(10)
      ..write(obj.notes)
      ..writeByte(11)
      ..write(obj.imagePath)
      ..writeByte(12)
      ..write(obj.imageUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CategoryAdapter extends TypeAdapter<Category> {
  @override
  final typeId = 1;

  @override
  Category read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Category(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String?,
      iconName: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Category obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.iconName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UnitAdapter extends TypeAdapter<Unit> {
  @override
  final typeId = 2;

  @override
  Unit read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Unit.kg;
      case 1:
        return Unit.pieces;
      case 2:
        return Unit.litres;
      case 3:
        return Unit.grams;
      case 4:
        return Unit.milligrams;
      case 5:
        return Unit.millilitres;
      case 6:
        return Unit.pack;
      case 7:
        return Unit.box;
      case 8:
        return Unit.carton;
      case 9:
        return Unit.bottle;
      case 10:
        return Unit.bag;
      case 11:
        return Unit.pair;
      case 12:
        return Unit.set;
      case 13:
        return Unit.roll;
      case 14:
        return Unit.dozen;
      default:
        return Unit.kg;
    }
  }

  @override
  void write(BinaryWriter writer, Unit obj) {
    switch (obj) {
      case Unit.kg:
        writer.writeByte(0);
      case Unit.pieces:
        writer.writeByte(1);
      case Unit.litres:
        writer.writeByte(2);
      case Unit.grams:
        writer.writeByte(3);
      case Unit.milligrams:
        writer.writeByte(4);
      case Unit.millilitres:
        writer.writeByte(5);
      case Unit.pack:
        writer.writeByte(6);
      case Unit.box:
        writer.writeByte(7);
      case Unit.carton:
        writer.writeByte(8);
      case Unit.bottle:
        writer.writeByte(9);
      case Unit.bag:
        writer.writeByte(10);
      case Unit.pair:
        writer.writeByte(11);
      case Unit.set:
        writer.writeByte(12);
      case Unit.roll:
        writer.writeByte(13);
      case Unit.dozen:
        writer.writeByte(14);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UnitAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
