import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'package:merchant_inventory_vault/04-data/model/product.dart';

// add Category
Future<void> addCategory(Category category) async {
  final box = Hive.box<Category>('category');
  await box.put(category.id, category);
}

// delete category
Future<void> deleteCategory(Category category) async {
  final box = Hive.box<Category>('category');
  await box.delete(category.id);
}

// edit/update
Future<void> updateCategory(Category category) async {
  final box = Hive.box<Category>('category');
  await box.put(category.id, category);
}

// get category  by id

Category? getCategoryById(String id) {
  final box = Hive.box<Category>('category');
  return box.get(id);
}

List<Category> getAllCategory() {
  final box = Hive.box<Category>('category');
  return box.values.toList();
}
