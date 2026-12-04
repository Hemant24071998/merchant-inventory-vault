import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';

class CategoryProducts extends ConsumerWidget {
  final Category category;

  const CategoryProducts({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productViewModelNotifier);

    // Get only products belonging to this category.
    final categoryProducts = products
        .where((product) => product.categoryId == category.id)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: categoryProducts.isEmpty
            ? const Center(child: Text('No products in this category yet.'))
            : ListView.separated(
                itemCount: categoryProducts.length,
                separatorBuilder: (_, _) => SizedBox(height: 8.h),
                itemBuilder: (context, index) {
                  final product = categoryProducts[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        'Stock: ${product.quantity} ${product.unit.name}',
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('₹${product.sellingPrice.toStringAsFixed(2)}'),
                          Text(
                            'Cost: ₹${product.costPrice.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
