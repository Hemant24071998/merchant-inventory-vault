import 'package:flutter_test/flutter_test.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/04-data/model/unit.dart';
import 'package:merchant_inventory_vault/05_Logic/product_sorting.dart';

void main() {
  // since to test we nee dto give a list of producs main chnage swil be in product id , price and

  // test 1

  test("'sorts products by selling price from high to low", () {
    // Arrange: create our test data
    final products = [
      makeProduct(id: '1', name: "rice", sellingPrice: 60),
      makeProduct(id: '2', name: "wheat", sellingPrice: 40),
      makeProduct(id: '3', name: "pulses", sellingPrice: 90),
    ];
    //Act :call the fucntion
    final result = sortProducts(products, ProductSortOption.priceHighToLow);

    //insert : check the resulting order
    expect(result.map((products) => products.sellingPrice).toList(), [
      90.0,
      60.0,
      40.0,
    ]);
  });

  // test 2 :- empty list
  test("returns an empty list when no products exist", () {
    final product = <Product>[];
    final result = sortProducts(product, ProductSortOption.priceHighToLow);

    expect(result, isEmpty);
  });

  // test 3:Single product
  test("handles a single product", () {
    final product = [makeProduct(id: '1', name: 'barley', sellingPrice: 69)];
    final result = sortProducts(product, ProductSortOption.priceHighToLow);

    expect(result.map((products) => products.sellingPrice).toList(), [69.0]);
  });

  // test 4: duplicate price
  test("retains products with duplicate selling prices", () {
    // Arrange: create our test data
    final products = [
      makeProduct(id: '1', name: "rice", sellingPrice: 60),
      makeProduct(id: '2', name: "wheat", sellingPrice: 60),
      makeProduct(id: '3', name: "pulses", sellingPrice: 90),
    ];
    //Act :call the fucntion
    final result = sortProducts(products, ProductSortOption.priceHighToLow);

    //insert : check the resulting order
    expect(result.map((products) => products.sellingPrice).toList(), [
      90.0,
      60.0,
      60.0,
    ]);
  });
  // test 5: Zero price

  test("places zero-priced products after positive-priced products", () {
    // Arrange: create our test data
    final products = [
      makeProduct(id: '1', name: "rice", sellingPrice: 0),
      makeProduct(id: '2', name: "wheat", sellingPrice: 60),
      makeProduct(id: '3', name: "pulses", sellingPrice: 80),
    ];
    //Act :call the fucntion
    final result = sortProducts(products, ProductSortOption.priceHighToLow);

    //insert : check the resulting order
    expect(result.map((products) => products.sellingPrice).toList(), [
      80.0,
      60.0,
      0.0,
    ]);
  });
}

Product makeProduct({
  required String id,
  required String name,
  required double sellingPrice,
}) {
  return Product(
    id: id,
    name: name,
    categoryId: 'category-1',
    quantity: 10,
    unit: Unit.kg,
    costPrice: 20.0,
    sellingPrice: sellingPrice,
    supplier: null,
    notes: null,
    imagePath: null,
    addedOn: DateTime(2024, 8, 1),
    lastUpdated: DateTime(2024, 8, 1),
  );
}
