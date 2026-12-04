import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final int productCount;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.productCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 1,
      shadowColor: const Color(0xFF1E293B).withValues(alpha: 0.06),
      margin: EdgeInsets.only(bottom: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: Colors.grey.shade100),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w),

          leading: Container(
            width: 56.r,
            height: 56.r,
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Image.asset(
              category.iconName,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.category_outlined);
              },
            ),
          ),

          title: Text(
            category.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: const Color(0xFF1E293B),
            ),
          ),

          subtitle: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              '$productCount ${productCount == 1 ? 'product' : 'products'}',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            ),
          ),

          trailing: Icon(
            Icons.chevron_right,
            color: Colors.grey.shade500,
            size: 24.r,
          ),

          onTap: onTap,
        ),
      ),
    );
  }
}
