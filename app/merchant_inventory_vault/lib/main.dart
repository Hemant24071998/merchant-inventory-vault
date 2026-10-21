import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';
import '01_Presentation/Add_product/add_product.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '01_Presentation/category/category_form.dart';
import '01_Presentation/product list/product_list.dart';
import '01_Presentation/category/category_card.dart';
import '01_Presentation/category/categories.dart';

void main() {
  runApp(const MyApp());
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
          title: 'Inventory App',
          home: const CategoryForm(),
        );
      },
    );
  }
}
