import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';

// date in dd mm yyyy formant
import 'package:intl/intl.dart';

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
        leading: IconButton(
          onPressed: () {
            // back button
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Product Details"),
        // linking edit icon to edit product page
        actions: [
          IconButton(
            onPressed: () {
              // edit button linking
            },
            icon: Icon(Icons.edit),
          ),
        ],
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
                  Text("₹${product.costPrice}"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Selling Price"),
                  // selling price update itself
                  Text("₹${product.sellingPrice}"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Supplier"),
                  // supplier name update itself
                  Text(product.supplier ?? "Not Provided"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Added on"),
                  Text(DateFormat('dd MMM YYYY').format(product.addedOn)),
                  // date forma in dd month yyyy
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Last Updated"),
                  // date format in dd month yyyy
                  Text(DateFormat('dd MMM YYYY').format(product.lastUpdated)),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Notes"),
                  // notes data from hive
                  Text(product.notes ?? "no notes"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
