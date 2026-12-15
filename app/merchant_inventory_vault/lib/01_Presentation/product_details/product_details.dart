import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/settings/app_preference_provider.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/01_Presentation/edit_product/edit_product.dart';
import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';
import 'package:merchant_inventory_vault/05_Logic/currency_formatter.dart';

const Color _navy = Color(0xFF101C50);
const Color _muted = Color(0xFF68758D);
const Color _divider = Color(0xFFE6EAF0);
const Color _background = Color(0xFFFAFBFF);

class ProductDetails extends ConsumerWidget {
  final Product product;
  final Category? category;

  const ProductDetails({
    super.key,
    required this.product,
    required this.category,
  });

  String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentProduct = ref
        .watch(productViewModelNotifier)
        .firstWhere((item) => item.id == product.id, orElse: () => product);

    // Read the currently selected currency.
    final currency = ref.watch(appPreferencesProvider).currency;

    return Scaffold(
      backgroundColor: _background,

      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,

        title: Text(
          'Product Details',
          style: TextStyle(
            fontSize: 19.sp,
            fontWeight: FontWeight.w700,
            color: _navy,
          ),
        ),

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, size: 23.r),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProduct(product: currentProduct),
                ),
              );
            },
            icon: Icon(Icons.edit_outlined, size: 23.r),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 28.h),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product header
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProductImage(
                  imagePath: currentProduct.imagePath,
                  imageUrl: currentProduct.imageUrl,
                  width: 88.w,
                  height: 100.h,
                  borderRadius: 9.r,
                  fit: BoxFit.contain,
                ),

                SizedBox(width: 14.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentProduct.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _navy,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(height: 6.h),

                      Text(
                        'Category: ${category?.name ?? 'Uncategorized'}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _muted,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 6.h),

                      Text(
                        'Stock: ${currentProduct.quantity} '
                        '${currentProduct.unit.displayName}',
                        style: TextStyle(
                          color: _muted,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        CurrencyFormatter.format(
                          currentProduct.sellingPrice,
                          currency,
                        ),
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 18.h),

            Divider(color: _divider, thickness: 1),

            SizedBox(height: 14.h),

            // Product information heading
            Text(
              'Product Information',
              style: TextStyle(
                color: _navy,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(height: 12.h),

            _ProductInfoRow(
              label: 'Purchase Price',
              value: CurrencyFormatter.format(
                currentProduct.costPrice,
                currency,
              ),
            ),

            _ProductInfoRow(
              label: 'Selling Price',
              value: CurrencyFormatter.format(
                currentProduct.sellingPrice,
                currency,
              ),
            ),

            _ProductInfoRow(
              label: 'Supplier',
              value: currentProduct.supplier ?? 'Not provided',
            ),

            _ProductInfoRow(
              label: 'Added On',
              value: formatDate(currentProduct.addedOn),
            ),

            _ProductInfoRow(
              label: 'Last Updated',
              value: formatDate(currentProduct.lastUpdated),
            ),

            _ProductInfoRow(
              label: 'Notes',
              value: currentProduct.notes ?? 'No notes',
              showDivider: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;

  const _ProductInfoRow({
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 112.w,
                child: Text(
                  label,
                  style: TextStyle(
                    color: _muted,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  softWrap: true,
                  style: TextStyle(
                    color: _navy,
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        if (showDivider) Divider(height: 1, thickness: 0.7, color: _divider),
      ],
    );
  }
}
