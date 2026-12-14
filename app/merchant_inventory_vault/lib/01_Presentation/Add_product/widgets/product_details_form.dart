import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/settings/app_preference_provider.dart';
import 'package:merchant_inventory_vault/04-data/model/product.dart';
import 'package:merchant_inventory_vault/05_Logic/currency_formatter.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);

class ProductDetailsForm extends ConsumerWidget {
  const ProductDetailsForm({
    super.key,
    required this.categoryField,
    required this.productNameController,
    required this.purchasePriceController,
    required this.sellingPriceController,
    required this.quantityController,
    required this.selectedUnit,
    required this.onUnitChanged,
    required this.supplierController,
    required this.notesController,
  });

  final Widget categoryField;
  final TextEditingController productNameController;
  final TextEditingController purchasePriceController;
  final TextEditingController sellingPriceController;
  final TextEditingController quantityController;
  final Unit? selectedUnit;
  final ValueChanged<Unit?> onUnitChanged;
  final TextEditingController supplierController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(appPreferencesProvider).currency;
    final currencySymbol = CurrencyFormatter.symbol(currency);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _fieldLabel('Product Name*'),
        TextField(
          controller: productNameController,
          decoration: _fieldDecoration(
            hintText: 'e.g. Aashirvaad Atta 1kg',
            prefixIcon: _fieldIcon(Icons.inventory_2_outlined),
          ),
        ),

        SizedBox(height: 12.h),

        categoryField,

        SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel('Purchase Price'),
                  TextField(
                    controller: purchasePriceController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _fieldDecoration(
                      prefixText: '$currencySymbol ',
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
                    controller: sellingPriceController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _fieldDecoration(
                      prefixText: '$currencySymbol ',
                      hintText: 'e.g. 40.00',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel('Quantity'),
                  TextField(
                    controller: quantityController,
                    keyboardType: TextInputType.number,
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
                  DropdownButtonFormField<Unit>(
                    initialValue: selectedUnit,
                    isExpanded: true,
                    menuMaxHeight: 300.h,
                    decoration: _fieldDecoration(
                      prefixIcon: _fieldIcon(Icons.scale_outlined),
                      hintText: 'Select unit',
                    ),
                    items: Unit.values.map((unit) {
                      return DropdownMenuItem<Unit>(
                        value: unit,
                        child: Text(
                          unit.displayName,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: _navy, fontSize: 12.5.sp),
                        ),
                      );
                    }).toList(),
                    onChanged: onUnitChanged,
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        _fieldLabel('Brand / Supplier'),
        TextField(
          controller: supplierController,
          decoration: _fieldDecoration(
            prefixIcon: _fieldIcon(Icons.local_shipping_outlined),
            hintText: 'e.g. ITC Limited (optional)',
          ),
        ),

        SizedBox(height: 12.h),

        _fieldLabel('Notes*'),
        TextField(
          controller: notesController,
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
    );
  }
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

OutlineInputBorder _inputBorder({Color color = _border, double width = 1}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: color, width: width),
  );
}
