import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_border/dotted_border.dart';

import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/02_viewmodel/productviewmodel/product_viewmodel.dart';
import 'package:merchant_inventory_vault/04-data/model/unit.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);
const Color _background = Color(0xFFFAFBFF);

OutlineInputBorder _inputBorder({Color color = _border, double width = 1}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: color, width: width),
  );
}

InputDecoration _fieldDecoration({
  String? hintText,
  Widget? prefixIcon,
  String? prefixText,
  EdgeInsetsGeometry? contentPadding,
}) {
  return InputDecoration(
    hintText: hintText,
    prefixIcon: prefixIcon,
    prefixText: prefixText,
    filled: true,
    fillColor: Colors.white,
    isDense: true,
    contentPadding:
        contentPadding ??
        EdgeInsets.symmetric(horizontal: 12.w, vertical: 13.h),
    hintStyle: TextStyle(
      color: _muted,
      fontSize: 12.5.sp,
      fontWeight: FontWeight.w400,
    ),
    prefixStyle: TextStyle(
      color: _navy,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
    ),
    prefixIconConstraints: BoxConstraints(minWidth: 44.w, minHeight: 46.h),
    border: _inputBorder(),
    enabledBorder: _inputBorder(),
    focusedBorder: _inputBorder(color: _blue, width: 1.4),
    errorBorder: _inputBorder(color: Colors.red),
    focusedErrorBorder: _inputBorder(color: Colors.red, width: 1.4),
  );
}

class AddProduct extends ConsumerStatefulWidget {
  const AddProduct({super.key});

  @override
  ConsumerState<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends ConsumerState<AddProduct> {
  // Text Editing Controllers
  final productNameTextCtrl = TextEditingController();
  final purchasePriceTextCtrl = TextEditingController();
  final sellingPriceTextCtrl = TextEditingController();
  final quantityTextCtrl = TextEditingController();
  final unitTextCtrl = TextEditingController();
  final supplierTextCtrl = TextEditingController();
  final notesTextCtrl = TextEditingController();

  // Selected Category ID
  String? selectedCategoryId;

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

  Widget _fieldLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5.h),
      child: Text(
        text,
        style: TextStyle(
          color: _navy,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _fieldIcon(IconData icon) {
    return Icon(icon, size: 19.r, color: _muted);
  }

  // Convert entered unit text into Unit enum
  Unit? _getSelectedUnit(String value) {
    final input = value.trim().toLowerCase();

    for (final unit in Unit.values) {
      if (unit.name.toLowerCase() == input) {
        return unit;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    // Get actual Category objects from Riverpod
    final categories = ref.watch(categoryViewModelProvider);

    return Scaffold(
      backgroundColor: _background,

      // App bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        toolbarHeight: 56.h,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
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

      // Form
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product Image
            DottedBorder(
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
                          color: _blue,
                        ),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      'Add Product Image',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 5.h),

                    Text(
                      'Tap to take photo or choose from gallery',
                      style: TextStyle(color: _muted, fontSize: 11.5.sp),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 14.h),

            // Product Name
            _fieldLabel('Product Name*'),

            TextField(
              controller: productNameTextCtrl,
              decoration: _fieldDecoration(
                hintText: 'e.g. Aashirvaad Atta 1kg',
                prefixIcon: _fieldIcon(Icons.inventory_2_outlined),
              ),
            ),

            SizedBox(height: 12.h),

            // Category
            _fieldLabel('Category*'),

            DropdownButtonFormField<String>(
              initialValue: selectedCategoryId,
              isExpanded: true,

              menuMaxHeight: 280.h,
              borderRadius: BorderRadius.circular(12.r),
              dropdownColor: Colors.white,
              elevation: 4,

              decoration: _fieldDecoration(
                hintText: 'Select Category',
                prefixIcon: _fieldIcon(Icons.grid_view_rounded),
              ),

              // Category ID is the dropdown value.
              // Category name is displayed to the user.
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category.id,
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: const Color(0xFF101C50),
                    ),
                  ),
                );
              }).toList(),

              onChanged: (value) {
                setState(() {
                  selectedCategoryId = value;
                });
              },
            ),

            SizedBox(height: 12.h),

            // Purchase Price and Selling Price
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Purchase Price'),

                      TextField(
                        controller: purchasePriceTextCtrl,
                        decoration: _fieldDecoration(
                          prefixText: '₹ ',
                          hintText: 'e.g. 32.00',
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Selling Price'),

                      TextField(
                        controller: sellingPriceTextCtrl,
                        decoration: _fieldDecoration(
                          prefixText: '₹ ',
                          hintText: 'e.g. 40.00',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Quantity and Unit
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Quantity'),

                      TextField(
                        controller: quantityTextCtrl,
                        decoration: _fieldDecoration(
                          prefixIcon: _fieldIcon(Icons.layers_outlined),
                          hintText: 'e.g. 25',
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Unit'),

                      TextField(
                        controller: unitTextCtrl,
                        decoration: _fieldDecoration(
                          prefixIcon: _fieldIcon(Icons.scale_outlined),
                          hintText: 'e.g. kg, L, pcs',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Supplier
            _fieldLabel('Supplier*'),

            TextField(
              controller: supplierTextCtrl,
              decoration: _fieldDecoration(
                prefixIcon: _fieldIcon(Icons.local_shipping_outlined),
                hintText: 'e.g. ITC Limited (optional)',
              ),
            ),

            SizedBox(height: 12.h),

            // Notes
            _fieldLabel('Notes*'),

            TextField(
              controller: notesTextCtrl,
              maxLines: 3,
              minLines: 3,
              textAlignVertical: TextAlignVertical.top,

              decoration: _fieldDecoration(
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 38.h),
                  child: _fieldIcon(Icons.notes_rounded),
                ),
                hintText: 'Add notes...',
                contentPadding: EdgeInsets.fromLTRB(12.w, 13.h, 12.w, 12.h),
              ),
            ),
          ],
        ),
      ),

      // Fixed bottom actions
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 10.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: const Border(
              top: BorderSide(color: Color(0xFFEDF0F7), width: 1),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.025),
                blurRadius: 8.r,
                offset: Offset(0, -2.h),
              ),
            ],
          ),

          child: Row(
            children: [
              // Cancel Button
              Expanded(
                child: SizedBox(
                  height: 46.h,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    style: OutlinedButton.styleFrom(
                      foregroundColor: _navy,
                      side: const BorderSide(color: _border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),

                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              // Add Product Button
              Expanded(
                child: SizedBox(
                  height: 46.h,
                  child: ElevatedButton(
                    onPressed: () async {
                      // Read text fields
                      final String name = productNameTextCtrl.text.trim();

                      final double? costPrice = double.tryParse(
                        purchasePriceTextCtrl.text.trim(),
                      );

                      final double? sellingPrice = double.tryParse(
                        sellingPriceTextCtrl.text.trim(),
                      );

                      final int? quantity = int.tryParse(
                        quantityTextCtrl.text.trim(),
                      );

                      final String supplier = supplierTextCtrl.text.trim();

                      final String notes = notesTextCtrl.text.trim();

                      // Selected Category UUID
                      final String? categoryId = selectedCategoryId;

                      // Selected Unit
                      final Unit? selectedUnit = _getSelectedUnit(
                        unitTextCtrl.text,
                      );

                      // Validation
                      if (name.isEmpty ||
                          categoryId == null ||
                          costPrice == null ||
                          sellingPrice == null ||
                          quantity == null ||
                          selectedUnit == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please fill all required fields correctly.',
                            ),
                            backgroundColor: Colors.redAccent,
                          ),
                        );

                        return;
                      }

                      // Add Product through Riverpod
                      try {
                        await ref
                            .read(productViewModelNotifier.notifier)
                            .addProduct(
                              name: name,
                              categoryId: categoryId,
                              quantity: quantity,
                              unit: selectedUnit,
                              costPrice: costPrice,
                              sellingPrice: sellingPrice,
                              supplier: supplier.isEmpty ? null : supplier,
                              notes: notes.isEmpty ? null : notes,
                            );

                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Failed to add product: $e'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                        }
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: _blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),

                    child: Text(
                      'Add Product',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
