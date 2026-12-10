import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/app_routes/app_routes.dart';

import 'package:merchant_inventory_vault/01_Presentation/Add_product/add_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/01_Presentation/online_product_search/online_product_search.dart';
import 'package:merchant_inventory_vault/01_Presentation/product_details/product_details.dart';
import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';

import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/05_Logic/stock_status.dart';
import 'product_card.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _background = Color(0xFFFAFBFF);

enum _ProductSortOption {
  newest,
  name,
  priceLowToHigh,
  priceHighToLow,
  quantityLowToHigh,
}

class ProductList extends ConsumerStatefulWidget {
  const ProductList({super.key});

  @override
  ConsumerState<ProductList> createState() => _ProductListState();
}

class _ProductListState extends ConsumerState<ProductList> {
  final TextEditingController _searchController = TextEditingController();

  _ProductSortOption _sortOption = _ProductSortOption.newest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddProductOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 20.h),
          decoration: BoxDecoration(
            color: _background,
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
                    color: _navy,
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  'Choose how you want to add your product',
                  style: TextStyle(color: _muted, fontSize: 12.sp),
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

  void _showSortOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sort Products',
                style: TextStyle(
                  color: _navy,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12.h),
              _sortTile(
                sheetContext,
                'Recently Added',
                _ProductSortOption.newest,
              ),
              _sortTile(sheetContext, 'Name: A to Z', _ProductSortOption.name),
              _sortTile(
                sheetContext,
                'Price: Low to High',
                _ProductSortOption.priceLowToHigh,
              ),
              _sortTile(
                sheetContext,
                'Price: High to Low',
                _ProductSortOption.priceHighToLow,
              ),
              _sortTile(
                sheetContext,
                'Quantity: Low to High',
                _ProductSortOption.quantityLowToHigh,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _sortTile(
    BuildContext sheetContext,
    String title,
    _ProductSortOption option,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      trailing: _sortOption == option
          ? const Icon(Icons.check_circle, color: _blue)
          : null,
      onTap: () {
        setState(() {
          _sortOption = option;
        });
        Navigator.pop(sheetContext);
      },
    );
  }

  List<Product> _sortProducts(Iterable<Product> products) {
    final sorted = List<Product>.of(products);

    switch (_sortOption) {
      case _ProductSortOption.newest:
        sorted.sort((a, b) => b.addedOn.compareTo(a.addedOn));
        break;

      case _ProductSortOption.name:
        sorted.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;

      case _ProductSortOption.priceLowToHigh:
        sorted.sort((a, b) => a.sellingPrice.compareTo(b.sellingPrice));
        break;

      case _ProductSortOption.priceHighToLow:
        sorted.sort((a, b) => b.sellingPrice.compareTo(a.sellingPrice));
        break;

      case _ProductSortOption.quantityLowToHigh:
        sorted.sort((a, b) => a.quantity.compareTo(b.quantity));
        break;
    }

    return sorted;
  }

  Widget _buildProductList({
    required BuildContext context,
    required List<Product> products,
    required Map<String, Category> categoryMap,
    required String emptyMessage,
  }) {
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
                emptyMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, fontSize: 14.sp),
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
        final category = categoryMap[product.categoryId];

        return _ProductCard(
          product: product,
          category: category,
          onTap: category == null
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProductDetails(product: product, category: category),
                    ),
                  );
                },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Read the same product and category providers used by the other screens.
    final products = ref.watch(productViewModelNotifier);
    final categories = ref.watch(categoryViewModelNotifier);

    final categoryMap = {
      for (final category in categories) category.id: category,
    };

    // Apply search to product name, category and supplier.
    final query = _searchController.text.trim().toLowerCase();

    final searchedProducts = products.where((product) {
      final categoryName =
          categoryMap[product.categoryId]?.name.toLowerCase() ?? '';

      return product.name.toLowerCase().contains(query) ||
          categoryName.contains(query) ||
          (product.supplier ?? '').toLowerCase().contains(query);
    }).toList();

    final allProducts = _sortProducts(searchedProducts);

    final lowStockProducts = _sortProducts(
      searchedProducts.where(
        (product) => stockStatus(product.quantity) == StockStatus.low,
      ),
    );

    final outOfStockProducts = _sortProducts(
      searchedProducts.where(
        (product) => stockStatus(product.quantity) == StockStatus.out,
      ),
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: _navy,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu_rounded),
          ),
          title: Text(
            'Product',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
          ),
          actions: [
            IconButton(
              onPressed: _showSortOptions,
              icon: const Icon(Icons.filter_list_rounded),
            ),
          ],
        ),
        body: Column(
          children: [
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
                  hintText: 'Search Product',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 14.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(color: Color(0xFFD5DFF0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(color: Color(0xFFD5DFF0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(color: _blue),
                  ),
                ),
              ),
            ),
            TabBar(
              indicatorColor: _blue,
              indicatorWeight: 2.5,
              labelColor: _blue,
              unselectedLabelColor: Colors.grey.shade600,
              labelStyle: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
              tabs: [
                Tab(text: 'All (${searchedProducts.length})'),
                Tab(text: 'Low Stock (${lowStockProducts.length})'),
                Tab(text: 'Out of stock (${outOfStockProducts.length})'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildProductList(
                    context: context,
                    products: allProducts,
                    categoryMap: categoryMap,
                    emptyMessage: query.isNotEmpty
                        ? 'No matching products found.'
                        : 'No products added yet. Tap + to add your first product.',
                  ),
                  _buildProductList(
                    context: context,
                    products: lowStockProducts,
                    categoryMap: categoryMap,
                    emptyMessage: 'No low-stock products.',
                  ),
                  _buildProductList(
                    context: context,
                    products: outOfStockProducts,
                    categoryMap: categoryMap,
                    emptyMessage: 'No out-of-stock products.',
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue[900],
          shape: const CircleBorder(),
          onPressed: () => _showAddProductOptions(context),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: 1,
          onTap: (index) {
            switch (index) {
              case 0:
                Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                break;

              case 1:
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
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final Category? category;
  final VoidCallback? onTap;

  const _ProductCard({
    required this.product,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13.r),
        child: Container(
          padding: EdgeInsets.all(11.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13.r),
            border: Border.all(color: const Color(0xFFE6EAF0)),
          ),
          child: Row(
            children: [
              ProductImage(
                imagePath: product.imagePath,
                width: 68.w,
                height: 68.h,
                borderRadius: 9.r,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _navy,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Category: ${category?.name ?? 'Uncategorized'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: _muted, fontSize: 11.5.sp),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Stock: ${product.quantity} ${product.unit.displayName}',
                      style: TextStyle(color: _muted, fontSize: 11.5.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '₹${product.sellingPrice.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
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
              Icon(icon, color: _blue, size: 25.r),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: _navy,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: TextStyle(color: _muted, fontSize: 11.sp),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: _muted, size: 22.r),
            ],
          ),
        ),
      ),
    );
  }
}
