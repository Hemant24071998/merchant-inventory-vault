import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_border/dotted_border.dart';

class AddProduct extends ConsumerWidget {
  const AddProduct({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? selectedCategory;
    List<String> categories = ['Flour', 'Oil', 'Spices', 'Noodles', 'Soap'];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        title: Text('Add Product'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

        child: Column(
          children: [
            // Product Image
            DottedBorder(
              options: RoundedRectDottedBorderOptions(
                color: const Color(0xFF93BFFF),
                strokeWidth: 1.5,
                dashPattern: [8, 5],
                radius: Radius.circular(10.r),
                padding: EdgeInsets.zero,
              ),

              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: const Color(0xFFF8FBFF),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 116.w,
                      height: 116.h,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFEAF2FF),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add_a_photo_outlined),
                        iconSize: 60.r,
                        color: const Color(0xFF1E3A8A),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      'Add Product Image',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                      ),
                    ),

                    SizedBox(height: 6.h),

                    Text(
                      "Tap to take photo or choose from gallery",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10.h),

            // Product Name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Product Name*",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5.h),

                TextField(
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                    prefixIcon: Icon(Icons.inventory_2_outlined),
                    hintText: 'e.g. Ashirvaad Atta 1kg',
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Category
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Category*",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5.h),

                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.grid_view),
                    hintText: 'Select Category',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                  ),

                  items: categories.map((String targetcategory) {
                    return DropdownMenuItem(
                      value: targetcategory,
                      child: Text(targetcategory),
                    );
                  }).toList(),

                  onChanged: (String? newvalue) {},
                ),
              ],
            ),

            // SP And CP
            SizedBox(height: 10.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Purchase Price"),

                      SizedBox(height: 5.h),

                      TextField(
                        decoration: InputDecoration(
                          prefixText: '₹ ',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 14.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Selling Price"),

                      SizedBox(height: 5.h),

                      TextField(
                        decoration: InputDecoration(
                          prefixText: '₹ ',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Quantity And Unit
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Quantity"),

                      SizedBox(height: 5.h),

                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.layers_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 14.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Unit"),

                      SizedBox(height: 5.h),

                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.scale_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Supplier
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Supplier*",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5.h),

                TextField(
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                    prefixIcon: Icon(Icons.local_shipping_outlined),
                    hintText: 'e.g. ITC Limited(optional)',
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Notes
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Notes*"),
                Stack(
                  children: [
                    TextField(
                      maxLines: 3,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.fromLTRB(
                          42.w,
                          12.h,
                          12.w,
                          12.h,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                    ),

                    Positioned(
                      left: 12.w,
                      top: 12.h,
                      child: Icon(Icons.notes, size: 20.r),
                    ),
                  ],
                ),
              ],
            ),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: const Text('Add Product'),
                    ),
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
