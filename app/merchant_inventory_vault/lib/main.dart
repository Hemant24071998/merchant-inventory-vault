import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';
import '01_Presentation/Add_product/add_product.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      child: MaterialApp(debugShowCheckedModeBanner: false, home: AddProduct()),
    ),
  );
}
