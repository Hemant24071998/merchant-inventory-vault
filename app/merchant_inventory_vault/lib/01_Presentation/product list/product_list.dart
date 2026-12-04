import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_inventory_vault/app_routes/app_routes.dart';
// packages for connecion
import 'package:merchant_inventory_vault/01_Presentation/Add_product/add_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/01_Presentation/online_product_search/online_product_search.dart';

class ProductList extends ConsumerWidget {
  const ProductList({super.key});

  void _showAddProductOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 20.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFBFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD5DFF0),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),

                SizedBox(height: 18.h),

                Text(
                  'Add Product',
                  style: TextStyle(
                    color: const Color(0xFF101C50),
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 5.h),

                Text(
                  'Choose how you want to add your product',
                  style: TextStyle(
                    color: const Color(0xFF647493),
                    fontSize: 12.sp,
                  ),
                ),

                SizedBox(height: 20.h),

                _AddProductOptionTile(
                  icon: Icons.edit_outlined,
                  title: 'Add Manually',
                  subtitle: 'Enter product details yourself',
                  onTap: () {
                    Navigator.pop(sheetContext);

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddProduct()),
                    );
                  },
                ),

                SizedBox(height: 12.h),

                _AddProductOptionTile(
                  icon: Icons.language_rounded,
                  title: 'Search Online',
                  subtitle: 'Find products from online catalogue',
                  onTap: () {
                    Navigator.pop(sheetContext);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OnlineProductSearchPage(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 10.h),

                TextButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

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
            _showAddProductOptions(context);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: 1,
          onTap: (index) {
            switch (index) {
              case 0:
                Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                break;

              case 1:
                // Already on Products.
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
      ),
    );
  }

  //widget buildlistview for the tabbar
}

class _AddProductOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AddProductOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(13.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: const Color(0xFFD5DFF0)),
          ),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF2453F5), size: 25.r),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: const Color(0xFF101C50),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: const Color(0xFF647493),
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: const Color(0xFF647493),
                size: 22.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
