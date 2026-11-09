import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
// this card is to be linking up with roduct catalogue and the catalogue.

// import viewmodel
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';

class ProductCard extends ConsumerWidget {
  final Product product;
  final Category category;

  const ProductCard({super.key, required this.product, required this.category});

  Future<void> showDeleteDialog(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Product?'),
          content: Text('Are you sure you want to delete ${product.name}?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true && context.mounted) {
      await ref.read(productViewModelNotifier.notifier).deleteProduct(product);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Padding(
        padding: EdgeInsets.all(10.r),
        child: Row(
          children: [
            // the clip goes around the image only
            ProductImage(
              imagePath: product.imagePath,
              width: 70.r,
              height: 70.r,
              borderRadius: 8,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 12.w),

            // middle: takes all the leftover space
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    category.name,
                    style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Stock: ${product.quantity} ${product.unit.name}',
                    style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            // right: a Column with fixed height, dots on top, price at bottom
            SizedBox(
              height: 70.r,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    height: 24.r,
                    width: 24.r,
                    child: PopupMenuButton<String>(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.more_vert),
                      onSelected: (value) {
                        if (value == 'edit') {
                          // edit page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditProduct(product: product),
                            ),
                          );
                        } else {
                          // confirm dialog, then delete
                          showDeleteDialog(context, ref);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ),
                  Text(
                    '₹ ${product.costPrice}',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
