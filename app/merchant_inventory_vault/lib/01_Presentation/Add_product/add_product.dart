import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/category_catalogue.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/04-data/model/unit.dart';

import 'widgets/product_category_picker.dart';
import 'widgets/product_details_form.dart';
import 'widgets/product_form_actions.dart';
import 'widgets/product_image_section.dart';

const Color _navy = Color(0xFF101C50);
const Color _background = Color(0xFFFAFBFF);

class AddProduct extends ConsumerStatefulWidget {
  const AddProduct({super.key});

  @override
  ConsumerState<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends ConsumerState<AddProduct> {
  // Form controllers stay here because this screen owns the form's values.
  final productNameTextCtrl = TextEditingController();
  final purchasePriceTextCtrl = TextEditingController();
  final sellingPriceTextCtrl = TextEditingController();
  final quantityTextCtrl = TextEditingController();
  final unitTextCtrl = TextEditingController();
  final supplierTextCtrl = TextEditingController();
  final notesTextCtrl = TextEditingController();

  String? selectedCategoryId;
  String? selectedNewCategoryName;
  bool _isSaving = false;

  @override
  void dispose() {
    productNameTextCtrl.dispose();
    purchasePriceTextCtrl.dispose();
    sellingPriceTextCtrl.dispose();
    quantityTextCtrl.dispose();
    unitTextCtrl.dispose();
    supplierTextCtrl.dispose();
    notesTextCtrl.dispose();
    super.dispose();
  }

  Unit? _getSelectedUnit(String value) {
    final input = value.trim().toLowerCase();

    for (final unit in Unit.values) {
      if (unit.name.toLowerCase() == input) return unit;
    }

    return null;
  }

  void _onCategorySelected(CategoryPickerSelection selection) {
    setState(() {
      selectedCategoryId = selection.categoryId;
      selectedNewCategoryName = selection.newCategoryName;
    });
  }

  Future<void> _saveProduct() async {
    if (_isSaving) return;

    final name = productNameTextCtrl.text.trim();
    final costPrice = double.tryParse(purchasePriceTextCtrl.text.trim());
    final sellingPrice = double.tryParse(sellingPriceTextCtrl.text.trim());
    final quantity = int.tryParse(quantityTextCtrl.text.trim());
    final selectedUnit = _getSelectedUnit(unitTextCtrl.text);
    final newCategoryName = selectedNewCategoryName?.trim();

    final hasCategory = selectedCategoryId != null ||
        (newCategoryName != null && newCategoryName.isNotEmpty);

    if (name.isEmpty ||
        !hasCategory ||
        costPrice == null ||
        sellingPrice == null ||
        quantity == null ||
        selectedUnit == null ||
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

      await ref.read(productViewModelNotifier.notifier).addProduct(
            name: name,
            categoryId: categoryId,
            quantity: quantity,
            unit: selectedUnit,
            costPrice: costPrice,
            sellingPrice: sellingPrice,
            supplier: supplierTextCtrl.text.trim().isEmpty
                ? null
                : supplierTextCtrl.text.trim(),
            notes: notesTextCtrl.text.trim().isEmpty
                ? null
                : notesTextCtrl.text.trim(),
            imagePath: null,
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
      if (mounted) setState(() => _isSaving = false);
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
            const ProductImageSection(),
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
              unitController: unitTextCtrl,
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
