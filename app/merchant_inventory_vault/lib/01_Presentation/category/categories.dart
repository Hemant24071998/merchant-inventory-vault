import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_inventory_vault/01_Presentation/category/category_form.dart';
import 'category_card.dart';

import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';

class Categories extends ConsumerWidget {
  const Categories({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu_rounded)),
        title: Text(
          "Categories",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.filter_list_rounded,
              color: Colors.black,
              fontWeight: FontWeight.bold,
              size: 24.r,
            ),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: "Search Categories",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),

              onTap: () {
                // search
              },
            ),

            SizedBox(height: 10.h),

            Expanded(
              child: ListView.builder(
                itemCount: 2,
                itemBuilder: (context, index) {
                  return CategoryCard();
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[900],
        shape: CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CategoryForm()),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: 1, // Products tab
        onTap: (index) {
          // Page navigation will be connected here.
        },
      ),
    );
  }
}
