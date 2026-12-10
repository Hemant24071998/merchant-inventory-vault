import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/01_Presentation/product%20list/product_list.dart';
import 'package:merchant_inventory_vault/01_Presentation/category/categories.dart';
import 'package:merchant_inventory_vault/05_Logic/stock_status.dart';
import 'package:merchant_inventory_vault/app_routes/app_routes.dart';
import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';

class Dashbord extends ConsumerWidget {
  const Dashbord({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    final products = ref.watch(productViewModelNotifier);
    // 1. Total inventory value (Cost Price × Quantity)
    final totalInventoryValue = products.fold<double>(
      0.0,
      (sum, product) => sum + (product.costPrice * product.quantity),
    );

    // 2. Total number of products
    final totalProducts = products.length;

    // 3. Total stock quantity
    final totalStockQuantity = products.fold<int>(
      0,
      (sum, product) => sum + product.quantity,
    );

    // 4. Low stock products
    final lowStockProducts = products
        .where((product) => stockStatus(product.quantity) == StockStatus.low)
        .toList();

    final lowStockCount = lowStockProducts.length;
    // 5. Out of stock products
    final outOfStockCount = products
        .where((product) => stockStatus(product.quantity) == StockStatus.out)
        .length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.menu_rounded,
            fontWeight: FontWeight.bold,
            size: 24.r,
          ),
        ),
        title: Text("Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [IconButton(onPressed: () {}, icon: Icon(LucideIcons.bell))],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total inventory value
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 5, 92, 243),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Total Inventory Value",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "₹ $totalInventoryValue",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 26.sp,
                        ),
                      ),
                    ],
                  ),
                  const Icon(LucideIcons.wallet, color: Colors.white, size: 40),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // First row of cards
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 216, 244, 219),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Total Products",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 6, 147, 11),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              "$totalProducts",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 18.sp,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          LucideIcons.box,
                          color: Colors.black,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 190, 220, 241),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Total Stock",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              "$totalStockQuantity",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 18.sp,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          LucideIcons.layers,
                          color: Colors.black,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Second row of cards
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 248, 229, 199),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Low Stock Items",
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              "$lowStockCount",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 18.sp,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          LucideIcons.alertTriangle,
                          color: Colors.black,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 245, 219, 249),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Out of Stock",
                              style: TextStyle(
                                color: Colors.pinkAccent,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              "$outOfStockCount",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 18.sp,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          LucideIcons.circleX,
                          color: Colors.black,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Low stock alerts heading
            // Low stock alerts heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Low Stock Alerts',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF10194A),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.products);
                  },
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: const Color(0xFF2453F5),
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Actual low-stock products
            if (lowStockProducts.isEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Text(
                  'No low-stock products right now.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13.sp,
                  ),
                ),
              )
            else
              Column(
                children: lowStockProducts.take(3).map((product) {
                  return Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        ProductImage(
                          imagePath: product.imagePath,
                          width: 52.w,
                          height: 52.h,
                          borderRadius: 8.r,
                          fit: BoxFit.cover,
                        ),

                        SizedBox(width: 12.w),

                        Expanded(
                          child: Text(
                            product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: const Color(0xFF101C50),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Text(
                          'Qty: ${product.quantity}',
                          style: TextStyle(
                            color: Colors.red.shade600,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

            SizedBox(height: 12.h),

            // Demo alert placeholders
            Column(
              children: List.generate(
                3,
                (index) => Container(
                  width: double.infinity,
                  height: 76,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              // Already on Dashboard.
              break;

            case 1:
              Navigator.pushReplacementNamed(context, AppRoutes.products);
              break;

            case 2:
              Navigator.pushReplacementNamed(context, AppRoutes.categories);
              break;

            case 3:
              Navigator.pushReplacementNamed(context, AppRoutes.more);
              break;
          }
        },
      ),
    );
  }
}
