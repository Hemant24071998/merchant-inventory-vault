import "package:hive_ce/hive_ce.dart";

// product file import
import "package:merchant_inventory_vault/04-data/model/product.dart";

// opening the box

Future<Box<Product>> producBox() async {
  return await Hive.openBox<Product>('product');
}
