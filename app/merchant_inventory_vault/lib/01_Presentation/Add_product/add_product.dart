import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/category_catalogue.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/04-data/model/online_product.dart';
import 'widgets/product_category_picker.dart';
import 'widgets/product_details_form.dart';
import 'widgets/product_form_actions.dart';
import 'widgets/product_image_section.dart';
import 'package:image_picker/image_picker.dart';

const Color _navy = Color(0xFF101C50);
const Color _background = Color(0xFFFAFBFF);

class AddProduct extends ConsumerStatefulWidget {
  final OnlineProduct? onlineProduct;

  const AddProduct({super.key, this.onlineProduct});

  @override
  ConsumerState<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends ConsumerState<AddProduct> {
  // Form controllers.
  final productNameTextCtrl = TextEditingController();
  final purchasePriceTextCtrl = TextEditingController();
  final sellingPriceTextCtrl = TextEditingController();
  final quantityTextCtrl = TextEditingController();
  final supplierTextCtrl = TextEditingController();
  final notesTextCtrl = TextEditingController();

  String? selectedCategoryId;
  String? selectedNewCategoryName;
  Unit? selectedUnit;
  XFile? selectedImage;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    final onlineProduct = widget.onlineProduct;

    if (onlineProduct == null) return;

    productNameTextCtrl.text = onlineProduct.name;

    supplierTextCtrl.text = onlineProduct.brand ?? '';

    final details = <String>[];

    if (onlineProduct.quantity != null) {
      details.add('Package size: ${onlineProduct.quantity}');
    }

    if (onlineProduct.categories != null) {
      details.add('Food Facts categories: ${onlineProduct.categories}');
    }

    notesTextCtrl.text = details.join('\n');
  }

  Future<void> _pickProductImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.white,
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
        maxWidth: 1600,
      );

      if (image != null && mounted) {
        setState(() {
          selectedImage = image;
        });
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to select image: $error')));
    }
  }

  @override
  void dispose() {
    productNameTextCtrl.dispose();
    purchasePriceTextCtrl.dispose();
    sellingPriceTextCtrl.dispose();
    quantityTextCtrl.dispose();
    supplierTextCtrl.dispose();
    notesTextCtrl.dispose();
    super.dispose();
  }

  void _onCategorySelected(CategoryPickerSelection selection) {
    setState(() {
      selectedCategoryId = selection.categoryId;
      selectedNewCategoryName = selection.newCategoryName;
    });
  }

  void _onUnitChanged(Unit? value) {
    setState(() {
      selectedUnit = value;
    });
  }

  Future<void> _saveProduct() async {
    if (_isSaving) return;

    final name = productNameTextCtrl.text.trim();
    final costPrice = double.tryParse(purchasePriceTextCtrl.text.trim());
    final sellingPrice = double.tryParse(sellingPriceTextCtrl.text.trim());
    final quantity = int.tryParse(quantityTextCtrl.text.trim());
    final newCategoryName = selectedNewCategoryName?.trim();
    final unit = selectedUnit;

    final hasCategory =
        selectedCategoryId != null ||
        (newCategoryName != null && newCategoryName.isNotEmpty);

    if (name.isEmpty ||
        !hasCategory ||
        costPrice == null ||
        sellingPrice == null ||
        quantity == null ||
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

    setState(() => _isSaving = true);

    try {
      late final String categoryId;

      if (selectedCategoryId != null) {
        categoryId = selectedCategoryId!;
      } else {
        final categories = ref.read(categoryViewModelNotifier);

        Category? existingCategory;

        for (final category in categories) {
          if (category.name.trim().toLowerCase() ==
              newCategoryName!.toLowerCase()) {
            existingCategory = category;
            break;
          }
        }

        if (existingCategory != null) {
          categoryId = existingCategory.id;
        } else {
          var iconName = 'default_folder';

          for (final option in categoryOptions) {
            if (option.name.trim().toLowerCase() ==
                newCategoryName!.toLowerCase()) {
              iconName = option.iconPath;
              break;
            }
          }

          final newCategory = await ref
              .read(categoryViewModelNotifier.notifier)
              .addCategory(
                name: newCategoryName!,
                description: null,
                iconName: iconName,
              );

          categoryId = newCategory.id;
        }
      }

      await ref
          .read(productViewModelNotifier.notifier)
          .addProduct(
            name: name,
            categoryId: categoryId,
            quantity: quantity,
            unit: unit,
            costPrice: costPrice,
            sellingPrice: sellingPrice,
            supplier: supplierTextCtrl.text.trim().isEmpty
                ? null
                : supplierTextCtrl.text.trim(),
            notes: notesTextCtrl.text.trim().isEmpty
                ? null
                : notesTextCtrl.text.trim(),
            imagePath: null,
            imageUrl: widget.onlineProduct?.imageUrl,
          );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Product saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to save product: $error'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoryViewModelNotifier);

    Category? selectedCategory;

    for (final category in categories) {
      if (category.id == selectedCategoryId) {
        selectedCategory = category;
        break;
      }
    }

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        toolbarHeight: 56.h,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, size: 22.r, color: _navy),
        ),
        title: Text(
          'Add Product',
          style: TextStyle(
            color: _navy,
            fontSize: 19.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProductImageSection(
              imagePath: selectedImage?.path,
              imageUrl: widget.onlineProduct?.imageUrl,
              onTap: _pickProductImage,
            ),
            SizedBox(height: 14.h),
            ProductDetailsForm(
              categoryField: ProductCategoryPicker(
                categories: categories,
                selectedCategory: selectedCategory,
                newCategoryName: selectedNewCategoryName,
                onSelected: _onCategorySelected,
              ),
              productNameController: productNameTextCtrl,
              purchasePriceController: purchasePriceTextCtrl,
              sellingPriceController: sellingPriceTextCtrl,
              quantityController: quantityTextCtrl,
              selectedUnit: selectedUnit,
              onUnitChanged: _onUnitChanged,
              supplierController: supplierTextCtrl,
              notesController: notesTextCtrl,
            ),
          ],
        ),
      ),
      bottomNavigationBar: ProductFormActions(
        isSaving: _isSaving,
        onCancel: () => Navigator.pop(context),
        onSave: _saveProduct,
      ),
    );
  }
}
