import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);

class ProductImageSection extends StatelessWidget {
  final String? imagePath;
  final String? imageUrl;
  final VoidCallback onTap;

  const ProductImageSection({
    super.key,
    this.imagePath,
    this.imageUrl,
    required this.onTap,
  });

  Widget _placeholder() {
    return Icon(Icons.add_a_photo_outlined, size: 34.r, color: _blue);
  }

  Widget _buildNetworkImage() {
    final url = imageUrl?.trim() ?? '';

    if (url.isEmpty) {
      return _placeholder();
    }

    return Image.network(
      url,
      width: 66.w,
      height: 66.h,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;

        return SizedBox(
          width: 66.w,
          height: 66.h,
          child: Center(
            child: SizedBox(
              width: 20.r,
              height: 20.r,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: _blue,
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, _, _) => _placeholder(),
    );
  }

  Widget _buildImage() {
    final path = imagePath?.trim() ?? '';

    // Local image takes priority.
    if (path.isNotEmpty) {
      return Image.file(
        File(path),
        width: 66.w,
        height: 66.h,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildNetworkImage(),
      );
    }

    // Otherwise display the Food Facts image.
    return _buildNetworkImage();
  }

  @override
  Widget build(BuildContext context) {
    final hasImage =
        (imagePath?.trim().isNotEmpty ?? false) ||
        (imageUrl?.trim().isNotEmpty ?? false);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: DottedBorder(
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
                child: ClipOval(child: Center(child: _buildImage())),
              ),

              SizedBox(height: 8.h),

              Text(
                hasImage ? 'Change Product Image' : 'Add Product Image',
                style: TextStyle(
                  color: _navy,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 5.h),

              Text(
                hasImage
                    ? 'Tap to take another photo or choose from gallery'
                    : 'Tap to take photo or choose from gallery',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, fontSize: 11.5.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
