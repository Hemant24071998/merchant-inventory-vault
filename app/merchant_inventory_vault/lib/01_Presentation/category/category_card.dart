import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String productCount;
  final String iconAsset;
  final Color iconColor;

  const CategoryCard({
    super.key,
    this.title = 'Flour',
    this.productCount = '12 products',
    this.iconAsset = 'assets/Category_icons_v1/grain_orange.png',
    this.iconColor = const Color(0xFFFF9800),
  });

  @override
  Widget build(BuildContext context) {
    // Automatically generate a lighter version of the icon colour.
    final Color iconBackgroundColor = Color.lerp(
      Colors.white,
      iconColor,
      0.12,
    )!;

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
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Image.asset(iconAsset, fit: BoxFit.contain),
          ),

          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: const Color(0xFF1E293B),
            ),
          ),

          subtitle: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              productCount,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            ),
          ),

          trailing: Icon(
            Icons.chevron_right,
            color: Colors.grey.shade500,
            size: 24.r,
          ),

          onTap: () {},
        ),
      ),
    );
  }
}
