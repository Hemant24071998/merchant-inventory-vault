import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:merchant_inventory_vault/01_Presentation/widgets/product_image.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/02_viewmodel/settings/app_preference_provider.dart';
import 'package:merchant_inventory_vault/05_Logic/currency_formatter.dart';

class EditProduct extends ConsumerStatefulWidget {
  final Product product;

  const EditProduct({super.key, required this.product});

  @override
  ConsumerState<EditProduct> createState() => EditProductState();
}

class EditProductState extends ConsumerState<EditProduct> {
  final productNameTextEditingCtrl = TextEditingController();
  final purchasePriceTextEditingCtrl = TextEditingController();
  final sellingPriceTextEditingCtrl = TextEditingController();
  final quantityTextEditingCtrl = TextEditingController();
  final supplierTextEditingCtrl = TextEditingController();
  final notesTextEditingCtrl = TextEditingController();

  String? selectedCategoryId;
  Unit? selectedUnit;
  XFile? selectedImage;

  bool isUpdating = false;

  static const navy = Color(0xFF101C50);
  static const blue = Color(0xFF2453F5);
  static const border = Color(0xFFD5DFF0);
  static const background = Color(0xFFFAFBFF);

  @override
  void initState() {
    super.initState();

    // Load existing product data into the controllers.
    final product = widget.product;

    productNameTextEditingCtrl.text = product.name;
    purchasePriceTextEditingCtrl.text = product.costPrice.toString();
    sellingPriceTextEditingCtrl.text = product.sellingPrice.toString();
    quantityTextEditingCtrl.text = product.quantity.toString();

    supplierTextEditingCtrl.text = product.supplier ?? '';
    notesTextEditingCtrl.text = product.notes ?? '';

    selectedCategoryId = product.categoryId;
    selectedUnit = product.unit;
  }

  @override
  void dispose() {
    productNameTextEditingCtrl.dispose();
    purchasePriceTextEditingCtrl.dispose();
    sellingPriceTextEditingCtrl.dispose();
    quantityTextEditingCtrl.dispose();
    supplierTextEditingCtrl.dispose();
    notesTextEditingCtrl.dispose();

    super.dispose();
  }

  InputDecoration _inputDecoration({String? prefixText}) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      prefixText: prefixText,
      prefixStyle: TextStyle(
        color: navy,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: blue, width: 1.4),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13.sp,
          color: navy,
        ),
      ),
    );
  }

  Future<void> _pickProductImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(sheetContext, ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(sheetContext, ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );

    if (source == null) return;

    try {
      final image = await ImagePicker().pickImage(
        source: source,
        imageQuality: 80,
      );

      if (image != null && mounted) {
        setState(() {
          selectedImage = image;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to select image: $e')));
    }
  }

  Widget _productImage() {
    return GestureDetector(
      onTap: _pickProductImage,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: selectedImage != null
                ? Image.file(
                    File(selectedImage!.path),
                    width: 70.r,
                    height: 70.r,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return ProductImage(
                        imagePath: widget.product.imagePath,
                        imageUrl: widget.product.imageUrl,
                        width: 70.r,
                        height: 70.r,
                        borderRadius: 8,
                        fit: BoxFit.cover,
                      );
                    },
                  )
                : ProductImage(
                    imagePath: widget.product.imagePath,
                    imageUrl: widget.product.imageUrl,
                    width: 70.r,
                    height: 70.r,
                    borderRadius: 8,
                    fit: BoxFit.contain,
                  ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                color: blue,
                borderRadius: BorderRadius.circular(5.r),
              ),
              child: Icon(Icons.edit, color: Colors.white, size: 12.r),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _updateProduct() async {
    final name = productNameTextEditingCtrl.text.trim();

    final costPrice = double.tryParse(purchasePriceTextEditingCtrl.text.trim());

    final sellingPrice = double.tryParse(
      sellingPriceTextEditingCtrl.text.trim(),
    );

    final quantity = int.tryParse(quantityTextEditingCtrl.text.trim());

    final categoryId = selectedCategoryId;
    final unit = selectedUnit;

    final categories = ref.read(categoryViewModelNotifier);

    final categoryExists = categories.any(
      (category) => category.id == categoryId,
    );

    if (name.isEmpty ||
        costPrice == null ||
        sellingPrice == null ||
        quantity == null ||
        categoryId == null ||
        !categoryExists ||
        unit == null ||
        costPrice < 0 ||
        sellingPrice < 0 ||
        quantity < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid product details.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    final updatedProduct = Product(
      id: widget.product.id,
      name: name,
      categoryId: categoryId,

      quantity: quantity,
      unit: unit,
      costPrice: costPrice,
      sellingPrice: sellingPrice,
      supplier: supplierTextEditingCtrl.text.trim().isEmpty
          ? null
          : supplierTextEditingCtrl.text.trim(),
      notes: notesTextEditingCtrl.text.trim().isEmpty
          ? null
          : notesTextEditingCtrl.text.trim(),
      imagePath: selectedImage?.path ?? widget.product.imagePath,
      imageUrl: widget.product.imageUrl,
      addedOn: widget.product.addedOn,
      lastUpdated: DateTime.now(),
    );

    setState(() {
      isUpdating = true;
    });

    try {
      await ref
          .read(productViewModelNotifier.notifier)
          .updateProduct(updatedProduct);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Product updated successfully.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update product: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isUpdating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoryViewModelNotifier);
    final currency = ref.watch(appPreferencesProvider).currency;
    final currencySymbol = CurrencyFormatter.symbol(currency);
    final categoryExists = categories.any(
      (category) => category.id == selectedCategoryId,
    );

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, weight: 700),
        ),

        title: const Text(
          'Edit Product',
          style: TextStyle(fontWeight: FontWeight.bold, color: navy),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            // Product Image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _productImage(),

                SizedBox(width: 16.w),

                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: productNameTextEditingCtrl,
                    builder: (context, value, child) {
                      return Text(
                        value.text.isEmpty ? widget.product.name : value.text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Product Name
            SizedBox(height: 10.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fieldLabel('Product Name*'),

                TextField(
                  controller: productNameTextEditingCtrl,
                  decoration: _inputDecoration(prefixText: '$currencySymbol '),
                ),
              ],
            ),

            // Category
            SizedBox(height: 10.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fieldLabel('Category*'),

                DropdownButtonFormField<String>(
                  initialValue: categoryExists ? selectedCategoryId : null,
                  hint: const Text('Select Category'),
                  isExpanded: true,
                  decoration: _inputDecoration(),
                  items: categories.map((category) {
                    return DropdownMenuItem<String>(
                      value: category.id,
                      child: Text(category.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategoryId = value;
                    });
                  },
                ),
              ],
            ),

            // Purchase and Selling Price
            SizedBox(height: 10.h),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Purchase Price*'),

                      TextField(
                        controller: purchasePriceTextEditingCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _inputDecoration(),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 16.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Selling Price*'),

                      TextField(
                        controller: sellingPriceTextEditingCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _inputDecoration(),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Quantity and Unit
            SizedBox(height: 10.h),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Quantity*'),

                      TextField(
                        controller: quantityTextEditingCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration(),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 16.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Unit*'),

                      DropdownButtonFormField<Unit>(
                        initialValue: selectedUnit,
                        isExpanded: true,
                        decoration: _inputDecoration(),
                        items: Unit.values.map((unit) {
                          return DropdownMenuItem<Unit>(
                            value: unit,
                            child: Text(unit.displayName),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedUnit = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Supplier
            SizedBox(height: 10.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fieldLabel('Supplier (Optional)'),

                TextField(
                  controller: supplierTextEditingCtrl,
                  decoration: _inputDecoration(),
                ),
              ],
            ),

            // Notes
            SizedBox(height: 10.h),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fieldLabel('Notes (Optional)'),

                TextField(
                  controller: notesTextEditingCtrl,
                  maxLines: 2,
                  decoration: _inputDecoration(),
                ),
              ],
            ),

            // Buttons
            SizedBox(height: 20.h),

            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: isUpdating
                          ? null
                          : () {
                              Navigator.pop(context);
                            },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: navy,
                        side: const BorderSide(color: border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: isUpdating ? null : _updateProduct,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: isUpdating
                          ? SizedBox(
                              height: 20.r,
                              width: 20.r,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Update Product'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
