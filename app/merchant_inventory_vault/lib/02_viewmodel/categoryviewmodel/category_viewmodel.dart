import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:merchant_inventory_vault/03_repository/categoryrepository/category_repo.dart'
    as categoryrepo;
import 'package:merchant_inventory_vault/04-data/model/product.dart';

class CategoryViewModel extends Notifier<List<Category>> {
  @override
  List<Category> build() {
    return categoryrepo.getAllCategory();
  }
  //

  Future<void> addCategory(Category category) async {
    try {
      await categoryrepo.addCategory(category);
      state = [
        ...state.where((existing) => existing.id != category.id),
        category,
      ];
    } catch (e) {
      //
    }
  }

  Future<void> updateCategory(Category category) async {
    try {
      await categoryrepo.updateCategory(category);
      state = state.map((oldcategory) {
        if (oldcategory.id == category.id) {
          return category;
        }
        return oldcategory;
      }).toList();
    } catch (e) {
      //
    }
  }

  Future<void> deleteCategory(Category category) async {
    try {
      await categoryrepo.deleteCategory(category);
      state = state.where((oldcategory) {
        return category.id != oldcategory.id;
      }).toList();
    } catch (e) {
      //
    }
  }
}
