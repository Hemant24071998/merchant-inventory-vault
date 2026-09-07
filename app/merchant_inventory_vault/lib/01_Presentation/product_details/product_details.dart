import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';

class ProductDetails extends ConsumerWidget {
  // get product by id from view model
  final int productId;

  const ProductDetails({super.key, required this.productId});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    final product = ref
        .read(productViewModelNotifier.notifier)
        .getProductByid(productId);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        title: Text("Product Details"),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.edit))],
      ),

      // BODY WILL BE DIVIDED INTO THREE SECTIONS FIRS SECTION IS IMAGE AND PRODUCT NAME AND CONTENTS.
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(""),
                  const SizedBox(width: 16),
                  Column(
                    children: [
                      // everything gets updated using hive stricture especiall viewmodel
                      Text((product!.name)),
                      Text("Category${product.category}"),
                      Text("Stock ${product.quantity}"),
                      Text("₹${product.sellingPrice}"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),
              Text("Product Information"),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Purchase price"),
                  // purchase price update itself
                  Text("₹"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Selling Price"),
                  // selling price update itself
                  Text("₹"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Supplier"),
                  // supplier name update itself
                  Text("supplier name update"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Added on"),

                  // date forma in dd month yyyy
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Last Updated"),
                  // date format in dd month yyyy
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Notes"),
                  // notes data from hive
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
