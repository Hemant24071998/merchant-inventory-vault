import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:merchant_inventory_vault/01_Presentation/Add_product/add_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/category/categories.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/product%20list/product_list.dart';
import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const Scaffold(body: ProductDetails()),
        );
      },
    );
  }
}
