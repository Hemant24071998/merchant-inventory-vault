import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'package:merchant_inventory_vault/03_repository/productrepository/product_repo.dart'
    as productrepo;

import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/04-data/model/unit.dart';

final productViewModelNotifier =
    NotifierProvider<ProductViewModel, List<Product>>(ProductViewModel.new);

class ProductViewModel extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    return productrepo.getAllProduct();
  }

  // Add product
  Future<void> addProduct({
    required String name,
    required String categoryId,
    required int quantity,
    required Unit unit,
    required double costPrice,
    required double sellingPrice,
    String? supplier,
    String? notes,
    String? imagePath,
  }) async {
    final now = DateTime.now();

    final product = Product(
      id: const Uuid().v4(),
      name: name,
      categoryId: categoryId,
      quantity: quantity,
      unit: unit,
      costPrice: costPrice,
      sellingPrice: sellingPrice,
      supplier: supplier,
      notes: notes,
      imagePath: imagePath,
      addedOn: now,
      lastUpdated: now,
    );

    await productrepo.addProduct(product);

    state = [...state, product];
  }

  // Update product
  Future<void> updateProduct(Product product) async {
    await productrepo.updateProduct(product);

    state = state.map((oldProduct) {
      if (oldProduct.id == product.id) {
        return product;
      }

      return oldProduct;
    }).toList();
  }

  // Delete product
  Future<void> deleteProduct(Product product) async {
    await productrepo.deleteProduct(product);

    state = state.where((oldProduct) {
      return oldProduct.id != product.id;
    }).toList();
  }

  // Get product by ID
  Product? getProductById(String id) {
    return productrepo.getProductById(id);
  }

  // Get all products
  List<Product> getAllProducts() {
    return state;
  }
}
