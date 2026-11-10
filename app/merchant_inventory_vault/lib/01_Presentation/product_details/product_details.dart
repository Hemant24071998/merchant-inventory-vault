import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import "package:merchant_inventory_vault/04-data/model/product.dart";
import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';
// date in dd mm yyyy formant

class ProductDetails extends ConsumerWidget {
  // get product by id from view model
  final Product product;
  final Category category;

  const ProductDetails({
    super.key,
    required this.product,
    required this.category,
  });

  String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentProduct = ref
        .watch(productViewModelNotifier)
        .firstWhere((item) => item.id == product.id, orElse: () => product);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // back button
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, fontWeight: FontWeight.bold, size: 32.r),
        ),
        title: Text(
          "Product Details",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp),
        ),
        centerTitle: true,
        // linking edit icon to edit product page
        actions: [
          IconButton(
            onPressed: () {
              // edit button linking
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      EditProduct(product: product),
                ),
              );
            },
            icon: Icon(Icons.edit, fontWeight: FontWeight.bold, size: 32.r),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ProductImage(
                    imagePath: currentProduct.imagePath,
                    width: 120.w,
                    height: 120.h,
                    borderRadius: 8,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentProduct.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: const Color(0xFF101C50),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Category: ${category.name}",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF68758D),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Stock: ${currentProduct.quantity} ${currentProduct.unit}",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF68758D),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "₹${currentProduct.sellingPrice.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18.sp,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20.h),
              const Divider(),
              SizedBox(height: 12.h),

              Text(
                "Product Information",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 12.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Purchase Price",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    "₹${currentProduct.costPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),

              const Divider(height: 1, color: Color(0xFFE6EAF0)),
              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Selling Price",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    "₹${currentProduct.sellingPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),

              const Divider(height: 1, color: Color(0xFFE6EAF0)),
              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Supplier",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    currentProduct.supplier ?? "Not provided",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),

              const Divider(height: 1, color: Color(0xFFE6EAF0)),
              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Added On",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    formatDate(currentProduct.addedOn),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),

              const Divider(height: 1, color: Color(0xFFE6EAF0)),
              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Last Updated",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    formatDate(currentProduct.lastUpdated),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),

              const Divider(height: 1, color: Color(0xFFE6EAF0)),
              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Notes",
                    style: TextStyle(color: Color(0xFF68758D)),
                  ),
                  Text(
                    currentProduct.notes ?? "No notes",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF101C50),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
