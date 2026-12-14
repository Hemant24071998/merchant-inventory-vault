import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/app_routes/app_routes.dart';
import 'package:merchant_inventory_vault/01_Presentation/app_drawer/app_drawer.dart';
import 'category_card.dart';
import 'category_products.dart';

class Categories extends ConsumerStatefulWidget {
  const Categories({super.key});

  @override
  ConsumerState<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends ConsumerState<Categories> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get categories and products from Riverpod.
    final categories = ref.watch(categoryViewModelNotifier);
    final products = ref.watch(productViewModelNotifier);

    // Filter categories according to search input.
    final filteredCategories = categories.where((category) {
      return category.name.toLowerCase().contains(
        searchQuery.trim().toLowerCase(),
      );
    }).toList();

    return Scaffold(
      // Existing AppBar preserved.
      drawer: const AppDrawer(),
      appBar: AppBar(
        leading: const AppDrawerButton(),
        title: const Text(
          'Categories',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.filter_list_rounded,
              color: Colors.black,
              size: 24.r,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          children: [
            // Category Search
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: 'Search Categories',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6.r),
                ),
                suffixIcon: searchQuery.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchQuery = '';
                          });
                        },
                      ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),

            SizedBox(height: 10.h),

            // Category List
            Expanded(
              child: filteredCategories.isEmpty
                  ? Center(
                      child: Text(
                        searchQuery.isEmpty
                            ? 'No categories available.'
                            : 'No matching categories found.',
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredCategories.length,
                      itemBuilder: (context, index) {
                        final category = filteredCategories[index];

                        // Calculate products belonging to this category.
                        final productCount = products
                            .where(
                              (product) => product.categoryId == category.id,
                            )
                            .length;

                        return CategoryCard(
                          category: category,
                          productCount: productCount,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    CategoryProducts(category: category),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // Existing bottom navigation.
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
              // Already on Categories.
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
