import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/01_Presentation/Add_product/add_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/01_Presentation/product%20list/product_card.dart';
import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/05_Logic/stock_status.dart';
import 'package:merchant_inventory_vault/app_routes/app_routes.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _background = Color(0xFFFAFBFF);

class CategoryProducts extends ConsumerStatefulWidget {
  final Category category;

  const CategoryProducts({super.key, required this.category});

  @override
  ConsumerState<CategoryProducts> createState() => _CategoryProductsState();
}

class _CategoryProductsState extends ConsumerState<CategoryProducts> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Display products belonging to the selected category.
  Widget _buildProductList(List<Product> products) {
    if (products.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: 48.r,
                color: const Color(0xFFB5C0D0),
              ),
              SizedBox(height: 12.h),
              Text(
                'No products found in this category.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, fontSize: 13.sp),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 100.h),
      itemCount: products.length,
      separatorBuilder: (_, _) => SizedBox(height: 10.h),
      itemBuilder: (context, index) {
        final product = products[index];

        return ProductCard(
          product: product,
          category: widget.category,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ProductDetails(product: product, category: widget.category),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final allProducts = ref.watch(productViewModelNotifier);

    // Filter products belonging to this category.
    final categoryProducts = allProducts
        .where((product) => product.categoryId == widget.category.id)
        .toList();

    // Search inside this category only.
    final query = _searchController.text.trim().toLowerCase();

    final searchedProducts = categoryProducts.where((product) {
      return product.name.toLowerCase().contains(query) ||
          (product.supplier ?? '').toLowerCase().contains(query);
    }).toList();

    // Stock filters.
    final lowStockProducts = searchedProducts
        .where((product) => stockStatus(product.quantity) == StockStatus.low)
        .toList();

    final outOfStockProducts = searchedProducts
        .where((product) => stockStatus(product.quantity) == StockStatus.out)
        .toList();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: _background,

        // Category header.
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: _navy,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,

          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded),
          ),

          title: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FF),
                  borderRadius: BorderRadius.circular(9.r),
                ),
                child: Icon(Icons.category_outlined, color: _blue, size: 23.r),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.category.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _navy,
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${categoryProducts.length} products',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        body: Column(
          children: [
            // Search products in the selected category.
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded, color: _muted),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  hintText: 'Search ${widget.category.name} products...',
                  hintStyle: TextStyle(color: _muted, fontSize: 12.sp),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 13.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: Color(0xFFD5DFF0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: Color(0xFFD5DFF0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: _blue),
                  ),
                ),
              ),
            ),

            // Product stock tabs.
            TabBar(
              indicatorColor: _blue,
              indicatorWeight: 2.5,
              labelColor: _blue,
              unselectedLabelColor: Colors.grey.shade600,
              labelStyle: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
              tabs: [
                Tab(text: 'All (${searchedProducts.length})'),
                Tab(text: 'Low Stock (${lowStockProducts.length})'),
                Tab(text: 'Out of Stock (${outOfStockProducts.length})'),
              ],
            ),

            // Product catalogue.
            Expanded(
              child: TabBarView(
                children: [
                  _buildProductList(searchedProducts),
                  _buildProductList(lowStockProducts),
                  _buildProductList(outOfStockProducts),
                ],
              ),
            ),
          ],
        ),

        // Add product button.
        floatingActionButton: FloatingActionButton(
          backgroundColor: _blue,
          shape: const CircleBorder(),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddProduct()),
            );
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),

        // Main navigation.
        bottomNavigationBar: BottomNavBar(
          currentIndex: 2,
          onTap: (index) {
            switch (index) {
              case 0:
                Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                break;

              case 1:
                Navigator.pushReplacementNamed(context, AppRoutes.products);
                break;

              case 2:
                Navigator.popUntil(
                  context,
                  (route) =>
                      route.settings.name == AppRoutes.categories ||
                      route.isFirst,
                );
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
}
