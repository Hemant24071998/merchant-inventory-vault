import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';

class EditProduct extends ConsumerStatefulWidget {
  final int productId;
  const EditProduct({super.key, required this.productId});
  @override
  EditProductState createState() => EditProductState();
}

class EditProductState extends ConsumerState<EditProduct> {
  Product? product;
  final productNameTextEditingCtrl = TextEditingController();
  final purchasePriceTextEditingCtrl = TextEditingController();
  final sellingPriceTextEditingCtrl = TextEditingController();
  final quantityTextEditingCtrl = TextEditingController();
  final supplierTextEditingCtrl = TextEditingController();
  final notesTextEditingCtrl = TextEditingController();

  List<String> categories = ['Flour', 'Oil', 'Spices', 'Noodles', 'Soap'];
  @override
  void dispose() {
    productNameTextEditingCtrl.dispose();
    purchasePriceTextEditingCtrl.dispose();
    sellingPriceTextEditingCtrl.dispose();
    quantityTextEditingCtrl.dispose();
    supplierTextEditingCtrl.dispose();
    notesTextEditingCtrl.dispose();

    super.dispose();
  }

  String? selectedCategory;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    product = ref
        .read(productViewModelNotifier.notifier)
        .getProductByid(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Edit Product'),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/flour.jpg',
                    height: 90,
                    width: 90,
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product!.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            //! product name
            SizedBox(height: 20),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Product Name*',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: productNameTextEditingCtrl,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            //! category
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Category*"),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: categories.map((String targetcategory) {
                    return DropdownMenuItem(
                      value: targetcategory,
                      child: Text(targetcategory),
                    );
                  }).toList(),
                  onChanged: (String? newvalue) {
                    setState(() {
                      selectedCategory = newvalue;
                    });
                  },
                ),
              ],
            ),

            SizedBox(height: 16),

            // ! price options
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Purchase Price*"),
                      TextField(
                        controller: purchasePriceTextEditingCtrl,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    children: [
                      Text('Selling Price*'),
                      TextField(
                        controller: sellingPriceTextEditingCtrl,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            //! quantity
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quantity*'),
                TextField(
                  controller: quantityTextEditingCtrl,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            //! supplier
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Supplier(Optional)"),
                TextField(
                  controller: supplierTextEditingCtrl,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            //! notes
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Notes(Optional)"),
                TextField(
                  controller: notesTextEditingCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Cancel"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("Update Product"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
