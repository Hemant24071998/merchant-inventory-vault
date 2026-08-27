import "package:flutter_riverpod/flutter_riverpod.dart";
import 'package:merchant_inventory_vault/03_repository/productrepository/product_repo.dart'
    as productRepo;
import 'package:merchant_inventory_vault/04-data/model/product.dart';

final productViewModelNotifier =
    NotifierProvider<ProductViewModel, List<Product>>(ProductViewModel.new);

class ProductViewModel extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    // TODO: implement build
    return productRepo.getAllProduct();
  }

  Future<void> addProduct(Product product) async {
    try {
      await productRepo.addProduct(product);
      state = [...state, product];
    } catch (e) {
      //
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await productRepo.updateProduct(product);
      state = state.map((oldproduct) {
        if (oldproduct.id == product.id) {
          return product;
        }
        return oldproduct;
      }).toList();
    } on Exception catch (e) {
      // TODO
    }
  }

  Future<void> deleteProduct(Product product) async {
    try {
      await productRepo.deleteProduct(product);
      state = state.where((oldproduct) {
        return product.id != oldproduct.id;
      }).toList();
    } on Exception catch (e) {
      //
    }
  }

  Product? getProductByid(int id) {
    try {
      return productRepo.getProductById(id);
    } on Exception catch (e) {
      return null;
    }
  }

  List<Product> getAllProducts() {
    return productRepo.getAllProduct();
  }
}
