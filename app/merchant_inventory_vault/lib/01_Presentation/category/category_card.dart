import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class CategoryCard extends ConsumerWidget {
  const CategoryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build

    return Card(
      elevation: 0,
      margin: EdgeInsets.only(bottom: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: Colors.grey.shade100),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: ListTile(
          leading: Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: Image.asset(
              'assets/Category_icons_v1/grain_orange.png',
              fit: BoxFit.contain,
            ),
          ),
          title: Text(
            "Flour",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: const Color(0xFF1E293B),
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              "12 products",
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
