import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/onlineproductviewmodel/online_product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/online_product.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);
const Color _background = Color(0xFFFAFBFF);

class OnlineProductSearchPage extends ConsumerStatefulWidget {
  const OnlineProductSearchPage({super.key});

  @override
  ConsumerState<OnlineProductSearchPage> createState() =>
      _OnlineProductSearchPageState();
}

class _OnlineProductSearchPageState
    extends ConsumerState<OnlineProductSearchPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Search online products
  Future<void> searchProducts() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a product name.')),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    await ref
        .read(onlineProductSearchViewModelProvider.notifier)
        .searchProducts(query);
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(onlineProductSearchViewModelProvider);

    return Scaffold(
      backgroundColor: _background,

      // App bar with back navigation
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        toolbarHeight: 70.h,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded, size: 24.r, color: _navy),
        ),

        title: Column(
          children: [
            Text(
              'Search Online Products',
              style: TextStyle(
                color: _navy,
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Find products to add to your inventory',
              style: TextStyle(
                color: _muted,
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search field and button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => searchProducts(),

                    decoration: InputDecoration(
                      hintText: 'Search product or brand...',
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: _muted,
                        size: 21.r,
                      ),

                      suffixIcon: IconButton(
                        onPressed: () {
                          searchController.clear();

                          ref
                              .read(
                                onlineProductSearchViewModelProvider.notifier,
                              )
                              .clearSearch();

                          setState(() {});
                        },
                        icon: Icon(
                          Icons.close_rounded,
                          color: _muted,
                          size: 18.r,
                        ),
                      ),

                      filled: true,
                      fillColor: Colors.white,
                      isDense: true,

                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 14.h,
                      ),

                      hintStyle: TextStyle(color: _muted, fontSize: 12.sp),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11.r),
                        borderSide: const BorderSide(color: _border),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11.r),
                        borderSide: const BorderSide(color: _border),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11.r),
                        borderSide: const BorderSide(color: _blue, width: 1.4),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 9.w),

                SizedBox(
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: searchState.isLoading ? null : searchProducts,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: _blue,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.blue.shade200,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),

                    child: Text(
                      'Search',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Results heading
            Row(
              children: [
                Icon(Icons.language_rounded, color: _muted, size: 19.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'Results from Open Food Facts',
                    style: TextStyle(
                      color: _muted,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 15.h),

            // Search results
            Expanded(child: _buildSearchResults(searchState)),
          ],
        ),
      ),
    );
  }

  // Build search results
  Widget _buildSearchResults(OnlineProductSearchState state) {
    // Loading state
    if (state.isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: _blue),
            SizedBox(height: 12.h),
            Text(
              'Searching product catalogue...',
              style: TextStyle(color: _muted, fontSize: 12.sp),
            ),
          ],
        ),
      );
    }

    // Error state
    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, color: Colors.redAccent, size: 38.r),
            SizedBox(height: 10.h),
            Text(
              state.error!,
              textAlign: TextAlign.center,
              style: TextStyle(color: _muted, fontSize: 12.sp),
            ),
            SizedBox(height: 12.h),
            TextButton(
              onPressed: searchProducts,
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    // Empty state
    if (state.products.isEmpty) {
      final bool hasQuery = searchController.text.trim().isNotEmpty;

      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              hasQuery
                  ? Icons.search_off_rounded
                  : Icons.shopping_basket_outlined,
              size: 48.r,
              color: _muted.withValues(alpha: 0.6),
            ),
            SizedBox(height: 12.h),
            Text(
              hasQuery
                  ? 'No matching products found.'
                  : 'Search for a product online.',
              style: TextStyle(
                color: _muted,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              'Try searching by product name or brand.',
              style: TextStyle(color: _muted, fontSize: 10.5.sp),
            ),
          ],
        ),
      );
    }

    // Display online products
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 12.h),
      itemCount: state.products.length,
      separatorBuilder: (_, _) => SizedBox(height: 11.h),

      itemBuilder: (context, index) {
        final product = state.products[index];

        return _buildProductCard(product);
      },
    );
  }

  // Product result card
  Widget _buildProductCard(OnlineProduct product) {
    return Container(
      padding: EdgeInsets.all(10.r),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13.r),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.035),
            blurRadius: 7.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),

      child: Row(
        children: [
          // Product image
          _buildProductImage(product),

          SizedBox(width: 11.w),

          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _navy,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 6.h),

                if (product.brand != null)
                  Text(
                    'Brand: ${product.brand}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: _muted, fontSize: 10.5.sp),
                  ),

                if (product.quantity != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'Pack Size: ${product.quantity}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: _muted, fontSize: 10.5.sp),
                  ),
                ],
              ],
            ),
          ),

          SizedBox(width: 5.w),

          // Select product
          TextButton.icon(
            onPressed: () {
              Navigator.pop<OnlineProduct>(context, product);
            },

            icon: Icon(Icons.add_rounded, size: 16.r),

            label: Text(
              'Select',
              style: TextStyle(fontSize: 10.5.sp, fontWeight: FontWeight.w600),
            ),

            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: _blue,
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 9.h),
              minimumSize: Size(0, 36.h),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Product image with fallback
  Widget _buildProductImage(OnlineProduct product) {
    final imageUrl = product.imageUrl;

    return Container(
      width: 66.w,
      height: 76.h,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FF),
        borderRadius: BorderRadius.circular(9.r),
      ),

      child: imageUrl == null || imageUrl.isEmpty
          ? Icon(Icons.image_not_supported_outlined, color: _muted, size: 28.r)
          : ClipRRect(
              borderRadius: BorderRadius.circular(9.r),
              child: Image.network(
                imageUrl,
                width: 66.w,
                height: 76.h,
                fit: BoxFit.contain,

                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.broken_image_outlined,
                    color: _muted,
                    size: 28.r,
                  );
                },
              ),
            ),
    );
  }
}
