import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/onlineproductviewmodel/online_product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/online_product.dart';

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
      appBar: AppBar(title: const Text('Search Online Products')),

      body: Padding(
        padding: EdgeInsets.all(16.r),

        child: Column(
          children: [
            // Search field
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => searchProducts(),
                    decoration: InputDecoration(
                      hintText: 'Search product...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10.w),

                ElevatedButton(
                  onPressed: searchState.isLoading ? null : searchProducts,
                  child: const Text('Search'),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            // Search results
            Expanded(child: _buildSearchResults(searchState)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(OnlineProductSearchState state) {
    // Loading state
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
    if (state.error != null) {
      return Center(child: Text(state.error!, textAlign: TextAlign.center));
    }

    // Empty state
    if (state.products.isEmpty) {
      return Center(
        child: Text(
          searchController.text.trim().isEmpty
              ? 'Search for a product online.'
              : 'No matching products found.',
        ),
      );
    }

    // Display products
    return ListView.separated(
      itemCount: state.products.length,
      separatorBuilder: (_, _) => const Divider(),

      itemBuilder: (context, index) {
        final product = state.products[index];

        return ListTile(
          leading: _buildProductImage(product),

          title: Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          subtitle: Text(
            [
              if (product.brand != null) product.brand!,
              if (product.quantity != null) product.quantity!,
            ].join(' • '),
          ),

          trailing: const Icon(Icons.add_circle_outline),

          onTap: () {
            // Return selected product to previous screen
            Navigator.pop<OnlineProduct>(context, product);
          },
        );
      },
    );
  }

  // Display online product image
  Widget _buildProductImage(OnlineProduct product) {
    final imageUrl = product.imageUrl;

    if (imageUrl == null || imageUrl.isEmpty) {
      return const SizedBox(
        width: 60,
        height: 60,
        child: Icon(Icons.image_not_supported_outlined),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.network(
        imageUrl,
        width: 60.w,
        height: 60.h,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox(
            width: 60,
            height: 60,
            child: Icon(Icons.broken_image_outlined),
          );
        },
      ),
    );
  }
}
