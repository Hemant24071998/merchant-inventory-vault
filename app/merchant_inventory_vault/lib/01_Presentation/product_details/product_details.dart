import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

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
            },
            icon: Icon(Icons.edit, fontWeight: FontWeight.bold, size: 32.r),
          ),
        ],
      ),

      // BODY WILL BE DIVIDED INTO THREE SECTIONS FIRS SECTION IS IMAGE AND PRODUCT NAME AND CONTENTS.
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/flour.jpg',
                    height: 120.h,
                    width: 120.w,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // everything gets updated using hive stricture especiall viewmodel
                      Text(
                        "Ashirvad Atta 1kg",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Category: Flour",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Stock: 25",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "₹40",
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
                children: [const Text("Purchase price"), const Text("₹32.00")],
              ),

              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Selling Price"), const Text("₹40.00")],
              ),

              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Supplier"), const Text("ITC Limited")],
              ),

              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const Text("Added On"), const Text("01 Aug 2024")],
              ),

              SizedBox(height: 8.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Last Updated"),
                  const Text("03 Aug 2024"),
                ],
              ),

              SizedBox(height: 8.h),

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
