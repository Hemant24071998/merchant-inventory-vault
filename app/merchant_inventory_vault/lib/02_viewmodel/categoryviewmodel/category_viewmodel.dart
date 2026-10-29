import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:merchant_inventory_vault/03_repository/categoryrepository/category_repo.dart'
    as categoryrepo;
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:uuid/uuid.dart';

class CategoryViewModel extends Notifier<List<Category>> {
  @override
  List<Category> build() {
    return categoryrepo.getAllCategory();
  }

  /// Adds a category by creating a fresh UUID v4 string in the business layer
  Future<void> addCategory({
    required String name,
    required String? description,
    required String iconName,
  }) async {
    try {
      // 1. Generate the unique 36-character String identifier
      final categoryid = const Uuid().v4();

      // 2. Instantiate the structurally complete model object
      final category = Category(
        id: categoryid,
        name: name,
        description: description,
        iconName: iconName,
      );

      // 3. Persist asynchronously to your Repository / Hive local disk storage
      await categoryrepo.addCategory(category);

      // 4. Thread-safe mutation update to notify listeners reactively across UI
      state = [
        ...state.where((existing) => existing.id != category.id),
        category,
      ];
    } catch (e) {
      // Production best practice: Catch, log, or pipe error configurations down to a UI notification stream
      ("Error creating category: $e");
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
      ("Error updating category: $e");
    }
  }

  Future<void> deleteCategory(Category category) async {
    try {
      await categoryrepo.deleteCategory(category);
      state = state.where((oldcategory) {
        return category.id != oldcategory.id;
      }).toList();
    } catch (e) {
      ("Error deleting category: $e");
    }
  }
}

// 5. Global access configuration declaration (Verify the provider name matches this reference)
final categoryViewModelProvider =
    NotifierProvider<CategoryViewModel, List<Category>>(() {
      return CategoryViewModel();
    });
