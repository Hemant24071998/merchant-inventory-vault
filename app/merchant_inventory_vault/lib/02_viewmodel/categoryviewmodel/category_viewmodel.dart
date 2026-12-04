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

  // Add category and return the saved Category object.
  Future<Category> addCategory({
    required String name,
    required String? description,
    required String iconName,
  }) async {
    final normalizedName = name.trim();

    if (normalizedName.isEmpty) {
      throw ArgumentError('Category name cannot be empty.');
    }

    // Prevent duplicate categories.
    for (final existing in state) {
      if (existing.name.trim().toLowerCase() == normalizedName.toLowerCase()) {
        return existing;
      }
    }

    final category = Category(
      id: const Uuid().v4(),
      name: normalizedName,
      description: description,
      iconName: iconName,
    );

    await categoryrepo.addCategory(category);

    state = [...state, category];

    return category;
  }

  // Update category.
  Future<void> updateCategory(Category category) async {
    await categoryrepo.updateCategory(category);

    state = state.map((oldCategory) {
      return oldCategory.id == category.id ? category : oldCategory;
    }).toList();
  }

  // Delete category.
  Future<void> deleteCategory(Category category) async {
    await categoryrepo.deleteCategory(category);

    state = state.where((oldCategory) {
      return oldCategory.id != category.id;
    }).toList();
  }

  // Get category by UUID.
  Category? getCategoryById(String id) {
    for (final category in state) {
      if (category.id == id) {
        return category;
      }
    }
    return null;
  }

  // Get all categories.
  List<Category> getAllCategories() {
    return state;
  }
}

final categoryViewModelNotifier =
    NotifierProvider<CategoryViewModel, List<Category>>(CategoryViewModel.new);
