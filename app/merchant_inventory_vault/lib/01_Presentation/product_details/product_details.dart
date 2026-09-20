import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';

// date in dd mm yyyy formant

class ProductDetails extends ConsumerWidget {
  // get product by id from view model
  final int productId;

  const ProductDetails({super.key, required this.productId});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final product = ref
    //   .read(productViewModelNotifier.notifier)
    // .getProductByid(productId);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // back button
          },
          icon: Icon(Icons.arrow_back, fontWeight: FontWeight.bold, size: 32),
        ),
        title: Text(
          "Product Details",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        // linking edit icon to edit product page
        actions: [
          IconButton(
            onPressed: () {
              // edit button linking
            },
            icon: Icon(Icons.edit, fontWeight: FontWeight.bold, size: 32),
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
                  Image.asset(
                    'assets/images/flour.jpg',
                    height: 120,
                    width: 120,
                    fit: BoxFit.fill,
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // everything gets updated using hive stricture especiall viewmodel
                      Text(
                        "Ashirvad Atta 1kg",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Category: Flour",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Stock: 25",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "₹40",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),
              Text(
                "Product Information",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Purchase price"), const Text("₹32.00")],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Selling Price"), const Text("₹40.00")],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Supplier"), const Text("ITC Limited")],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Added On"), const Text("01 Aug 2024")],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Last Updated"),
                  const Text("03 Aug 2024"),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Notes"),
                  const Text("Best selling product"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
