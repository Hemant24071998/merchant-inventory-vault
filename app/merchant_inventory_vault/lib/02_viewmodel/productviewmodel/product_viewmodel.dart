import "package:flutter_riverpod/flutter_riverpod.dart";
import 'package:merchant_inventory_vault/03_repository/productrepository/product_repo.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';

final productViewModelNotifier =
    NotifierProvider<ProductViewModel, List<Product>>(ProductViewModel.new);

class ProductViewModel extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    // TODO: implement build
    return [];
  }

   Future <void> addProduct(Product product) async{
    
  
  }

   Future <void> updateProduct(Product product) async{
   
  
  }

   Future <void> deleteProduct(Product product) async{
   
  
  }

   Product? getProductByid(int id){

   }

   
};
