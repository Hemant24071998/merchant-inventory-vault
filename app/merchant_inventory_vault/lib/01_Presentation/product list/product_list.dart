import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

// packages for connecion
import 'package:merchant_inventory_vault/01_Presentation/product list/product_card.dart';
import 'package:merchant_inventory_vault/01_Presentation/Add_product/add_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';

class ProductList extends ConsumerWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu_rounded)),
          title: Text('Product'),
          actions: [
            IconButton(
              onPressed: () {
                // for sorting so make sure this works
              },
              icon: Icon(Icons.filter_list_rounded),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),

              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),

                  hintText: 'Search Product',
                ),
              ),
            ),
            TabBar(
              indicatorColor: Colors.blue,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey.shade600,
              tabs: [
                Tab(text: 'All'),
                Tab(text: 'Low Stock'),
                Tab(text: 'Out of stock'),
              ],
            ),

            // sicne we need to make sure that the product catalogue has take as much as space
            // but also there is padding
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue[900],
          shape: CircleBorder(),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddProduct()),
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
      ),
    );
  }

  //widget buildlistview for the tabbar
}
