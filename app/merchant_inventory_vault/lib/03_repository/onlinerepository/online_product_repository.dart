import 'package:merchant_inventory_vault/04-data/model/online_product.dart';
import 'package:merchant_inventory_vault/04-data/data_source/online_product_search_data_source.dart';

class OnlineProductRepository {
  final OnlineProductSearchDataSource dataSource;

  OnlineProductRepository({required this.dataSource});

  Future<List<OnlineProduct>> searchProducts(String query) {
    return dataSource.searchProducts(query);
  }
}
