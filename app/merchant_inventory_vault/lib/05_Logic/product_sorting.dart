import 'package:merchant_inventory_vault/04-data/model/product.dart';

enum ProductSortOption {
  priceLowToHigh,
  priceHighToLow,
  stockLowToHigh,
  stockHighToLow,
  nameAZ,
  recentlyAdded,
}

List<Product> sortProducts(List<Product> products, ProductSortOption option) {
  // Create a copy so the original list remains unchanged.
  final sortedProducts = List<Product>.of(products);

  sortedProducts.sort((a, b) {
    switch (option) {
      // Selling Price: Low to High
      case ProductSortOption.priceLowToHigh:
        return a.sellingPrice.compareTo(b.sellingPrice);

      // Selling Price: High to Low
      case ProductSortOption.priceHighToLow:
        return b.sellingPrice.compareTo(a.sellingPrice);

      // Stock: Low to High
      case ProductSortOption.stockLowToHigh:
        return a.quantity.compareTo(b.quantity);

      // Stock: High to Low
      case ProductSortOption.stockHighToLow:
        return b.quantity.compareTo(a.quantity);

      // Product Name: A to Z
      case ProductSortOption.nameAZ:
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());

      // Recently Added
      case ProductSortOption.recentlyAdded:
        return b.addedOn.compareTo(a.addedOn);
    }
  });

  return sortedProducts;
}
