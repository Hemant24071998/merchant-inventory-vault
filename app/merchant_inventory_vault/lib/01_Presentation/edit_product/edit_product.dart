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
                // image assets
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text('ashirvad aataa 1kg')],
                ),
              ],
            ),
            SizedBox(height: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Product Name'),
                TextField(controller: productNameTextEditingCtrl),
              ],
            ),
            SizedBox(height: 10),
            Column(
              children: [
                Text("Category"),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text("Purchase Price"),
                    TextField(controller: purchasePriceTextEditingCtrl),
                  ],
                ),
                Column(
                  children: [
                    Text('Selling Price'),
                    TextField(controller: sellingPriceTextEditingCtrl),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                Text('Quantity'),
                TextField(controller: quantityTextEditingCtrl),
              ],
            ),
            Column(
              children: [
                Text("Supplier(Optional)"),
                TextField(controller: supplierTextEditingCtrl),
              ],
            ),
            Column(
              children: [
                Text("Notes(Optional)"),
                TextField(controller: notesTextEditingCtrl),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Cancel"),
                  ),
                ),
                const SizedBox(width: 10),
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
