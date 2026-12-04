import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImageSection extends StatelessWidget {
  const ProductImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        color: const Color(0xFFABC5FF),
        strokeWidth: 1.2,
        dashPattern: const [6, 4],
        radius: Radius.circular(12.r),
        padding: EdgeInsets.zero,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: const Color(0xFFF7FAFF),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Container(
              width: 66.w,
              height: 66.h,
              decoration: const BoxDecoration(
                color: Color(0xFFEAF1FF),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.add_a_photo_outlined,
                  size: 34.r,
                  color: const Color(0xFF2453F5),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Add Product Image',
              style: TextStyle(
                color: const Color(0xFF101C50),
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              'Tap to take photo or choose from gallery',
              style: TextStyle(
                color: const Color(0xFF647493),
                fontSize: 11.5.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
