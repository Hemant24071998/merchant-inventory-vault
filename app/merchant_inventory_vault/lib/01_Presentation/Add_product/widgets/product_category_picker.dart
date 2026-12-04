import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/04-data/model/product.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);
const Color _background = Color(0xFFFAFBFF);

class CategoryPickerSelection {
  final String? categoryId;
  final String? newCategoryName;

  const CategoryPickerSelection.existing(String id)
      : categoryId = id,
        newCategoryName = null;

  const CategoryPickerSelection.create(String name)
      : categoryId = null,
        newCategoryName = name;
}

class ProductCategoryPicker extends StatelessWidget {
  const ProductCategoryPicker({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.newCategoryName,
    required this.onSelected,
  });

  final List<Category> categories;
  final Category? selectedCategory;
  final String? newCategoryName;
  final ValueChanged<CategoryPickerSelection> onSelected;

  Future<void> _openPicker(BuildContext context) async {
    final searchController = TextEditingController();

    try {
      final selection = await showModalBottomSheet<CategoryPickerSelection>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheetContext) {
          return StatefulBuilder(
            builder: (sheetContext, setModalState) {
              final query = searchController.text.trim();
              final normalizedQuery = query.toLowerCase();
              final filteredCategories = categories.where((category) {
                return category.name.toLowerCase().contains(normalizedQuery);
              }).toList();
              final alreadyExists = categories.any(
                (category) =>
                    category.name.trim().toLowerCase() == normalizedQuery,
              );

              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
                ),
                child: Container(
                  height: MediaQuery.of(sheetContext).size.height * 0.70,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Select Category',
                              style: TextStyle(
                                color: _navy,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(sheetContext),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      TextField(
                        controller: searchController,
                        autofocus: true,
                        onChanged: (_) => setModalState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Search or create category...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchController.text.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    searchController.clear();
                                    setModalState(() {});
                                  },
                                  icon: const Icon(Icons.close),
                                ),
                          filled: true,
                          fillColor: _background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.r),
                            borderSide: const BorderSide(color: _border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.r),
                            borderSide: const BorderSide(color: _border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.r),
                            borderSide: const BorderSide(color: _blue),
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      if (query.isNotEmpty && !alreadyExists)
                        ListTile(
                          leading: Icon(
                            Icons.add_circle_outline,
                            color: _blue,
                            size: 26.r,
                          ),
                          title: Text(
                            'Create "$query"',
                            style: const TextStyle(
                              color: _blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: const Text(
                            'New category — created when product is saved',
                          ),
                          onTap: () => Navigator.pop(
                            sheetContext,
                            CategoryPickerSelection.create(query),
                          ),
                        ),
                      if (query.isNotEmpty && !alreadyExists)
                        const Divider(),
                      Expanded(
                        child: filteredCategories.isEmpty
                            ? Center(
                                child: Text(
                                  query.isEmpty
                                      ? 'No categories available.'
                                      : 'No matching categories.',
                                  style: TextStyle(
                                    color: _muted,
                                    fontSize: 13.sp,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                itemCount: filteredCategories.length,
                                separatorBuilder: (_, _) =>
                                    const Divider(height: 1),
                                itemBuilder: (context, index) {
                                  final category = filteredCategories[index];

                                  return ListTile(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                    ),
                                    leading: Image.asset(
                                      category.iconName,
                                      width: 30.w,
                                      height: 30.h,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, _, _) => Icon(
                                        Icons.category_outlined,
                                        color: _muted,
                                        size: 26.r,
                                      ),
                                    ),
                                    title: Text(
                                      category.name,
                                      style: TextStyle(
                                        color: _navy,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onTap: () => Navigator.pop(
                                      sheetContext,
                                      CategoryPickerSelection.existing(
                                        category.id,
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );

      if (selection != null) onSelected(selection);
    } finally {
      searchController.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedCategory != null || newCategoryName != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 5.h),
          child: Text(
            'Category*',
            style: TextStyle(
              color: _navy,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        InkWell(
          onTap: () => _openPicker(context),
          borderRadius: BorderRadius.circular(10.r),
          child: InputDecorator(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 13.h,
              ),
              prefixIcon: Icon(
                Icons.grid_view_rounded,
                size: 19.r,
                color: _muted,
              ),
              prefixIconConstraints:
                  BoxConstraints(minWidth: 44.w, minHeight: 46.h),
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: _blue, width: 1.4),
            ),
            child: Row(
              children: [
                if (selectedCategory != null) ...[
                  Image.asset(
                    selectedCategory!.iconName,
                    width: 24.w,
                    height: 24.h,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Icon(
                      Icons.category_outlined,
                      size: 22.r,
                      color: _muted,
                    ),
                  ),
                  SizedBox(width: 10.w),
                ] else if (newCategoryName != null) ...[
                  Icon(Icons.add_circle_outline, color: _blue, size: 22.r),
                  SizedBox(width: 10.w),
                ],
                Expanded(
                  child: Text(
                    selectedCategory?.name ??
                        newCategoryName ??
                        'Search or select category',
                    style: TextStyle(
                      color: hasSelection ? _navy : _muted,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down_rounded, color: _muted),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

OutlineInputBorder _inputBorder({
  Color color = _border,
  double width = 1,
}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: color, width: width),
  );
}
