import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'package:merchant_inventory_vault/04-data/model/product.dart';

// add product
Future<void> addProduct(Product product) async {
  final box = Hive.box<Product>('product');
  await box.put(product.id, product);
}

// delete
Future<void> deleteProduct(Product product) async {
  final box = Hive.box<Product>('product');
  await box.delete(product.id);
}

// edit/update
Future<void> updateProduct(Product product) async {
  final box = Hive.box<Product>('product');
  await box.put(product.id, product);
}

// get product by id

Product? getProductById(Product product) {
  final box = Hive.box<Product>('product');
  if (product!=null) {
    return box.get(product.id);
  }
}

//getallproduct
List<Product> getAllProduct(Product product) {
  final box = Hive.box<Product>('product');
  return box.values.toList();
}
