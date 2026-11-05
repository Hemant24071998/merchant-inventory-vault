import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '01_Presentation/category/categories.dart';
import '01_Presentation/footer/bottom_nav_bar.dart';
import '01_Presentation/dashboard/dashboard.dart';
import '01_Presentation/Add_product/add_product.dart';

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
          home: Scaffold(body: AddProduct()),
        );
      },
    );
  }
}
