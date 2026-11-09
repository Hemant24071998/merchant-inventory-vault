import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImage extends StatelessWidget {
  final String? imagePath;
  final String? imageUrl;
  final double? width;
  final double? height;
  final double borderRadius;
  final BoxFit fit;

  const ProductImage({
    super.key,
    this.imagePath,
    this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = 8,
    this.fit = BoxFit.cover,
  });

  Widget _placeholder(double imageWidth, double imageHeight) {
    return Container(
      width: imageWidth,
      height: imageHeight,
      color: const Color(0xFFF1F5F9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 25.r, color: Colors.grey.shade500),
          SizedBox(height: 3.h),
          Text(
            'No image',
            style: TextStyle(fontSize: 9.sp, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _networkImage(double imageWidth, double imageHeight) {
    final url = imageUrl?.trim() ?? '';

    if (url.isEmpty) {
      return _placeholder(imageWidth, imageHeight);
    }

    return Image.network(
      url,
      width: imageWidth,
      height: imageHeight,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }

        return _placeholder(imageWidth, imageHeight);
      },
      errorBuilder: (context, error, stackTrace) {
        return _placeholder(imageWidth, imageHeight);
      },
    );
  }

  Widget _image(double imageWidth, double imageHeight) {
    final path = imagePath?.trim() ?? '';

    // Prefer a locally uploaded or selected image.
    if (path.isNotEmpty) {
      return Image.file(
        File(path),
        width: imageWidth,
        height: imageHeight,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          // Fall back to the internet image if local image fails.
          return _networkImage(imageWidth, imageHeight);
        },
      );
    }

    // Otherwise display the internet image.
    return _networkImage(imageWidth, imageHeight);
  }

  @override
  Widget build(BuildContext context) {
    final imageWidth = width ?? 70.r;
    final imageHeight = height ?? 70.r;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius.r),
      child: SizedBox(
        width: imageWidth,
        height: imageHeight,
        child: _image(imageWidth, imageHeight),
      ),
    );
  }
}
