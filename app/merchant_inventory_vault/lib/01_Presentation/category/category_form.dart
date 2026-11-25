import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ViewModel
import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';

class CategoryForm extends ConsumerStatefulWidget {
  final int? categoryid;

  const CategoryForm({super.key, this.categoryid});

  @override
  CategoryFormState createState() => CategoryFormState();
}

class CategoryFormState extends ConsumerState<CategoryForm> {
  final categoryNameTextEditingCtrl = TextEditingController();
  final descriptionTextEditingCtrl = TextEditingController();

  String? selectedIcon;

  // Category icon assets
  static const List<String> categoryIcons = [
    'assets/categories/01_flour_and_atta.png',
    'assets/categories/02_rice_and_grains.png',
    'assets/categories/03_pulses_and_lentils.png',
    'assets/categories/04_cooking_oil.png',
    'assets/categories/05_dairy_products.png',
    'assets/categories/06_eggs.png',
    'assets/categories/07_spices_and_masala.png',
    'assets/categories/08_salt.png',
    'assets/categories/09_sugar_and_sweeteners.png',
    'assets/categories/10_noodles_and_pasta.png',
    'assets/categories/11_snacks_and_chips.png',
    'assets/categories/12_biscuits_and_cookies.png',
    'assets/categories/13_bread_and_bakery.png',
    'assets/categories/14_canned_and_jarred_foods.png',
    'assets/categories/15_meat_and_poultry.png',
    'assets/categories/16_fish_and_seafood.png',
    'assets/categories/17_beverages.png',
    'assets/categories/18_fruits_and_vegetables.png',
    'assets/categories/19_soap_and_personal_care.png',
    'assets/categories/20_household_cleaning.png',
  ];

  @override
  void dispose() {
    categoryNameTextEditingCtrl.dispose();
    descriptionTextEditingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_outlined),
        ),
        title: const Text(
          'Add Category',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

        child: Column(
          children: [
            // Category Name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Category',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: '*',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 5.h),

                TextField(
                  controller: categoryNameTextEditingCtrl,
                  decoration: InputDecoration(
                    hint: const Text('Flour'),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15.h,
                      horizontal: 15.w,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 15.h),

            // Description
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Description (Optional)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),

                SizedBox(height: 3.h),

                TextField(
                  controller: descriptionTextEditingCtrl,
                  decoration: InputDecoration(
                    hint: const Text('All types of flour products'),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15.h,
                      horizontal: 15.w,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Choose Icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Icon',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Selectable Category Icon Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 5,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.0,

              children: categoryIcons.map((iconPath) {
                final isSelected = selectedIcon == iconPath;

                return InkWell(
                  borderRadius: BorderRadius.circular(10.r),

                  onTap: () {
                    setState(() {
                      selectedIcon = iconPath;
                    });
                  },

                  child: Container(
                    padding: EdgeInsets.all(5.r),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFEAF1FF)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(10.r),

                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF2453F5)
                            : const Color(0xFFD5DFF0),
                        width: isSelected ? 2 : 1,
                      ),
                    ),

                    child: Stack(
                      children: [
                        Center(
                          child: Image.asset(iconPath, fit: BoxFit.contain),
                        ),

                        if (isSelected)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Icon(
                              Icons.check_circle,
                              color: const Color(0xFF2453F5),
                              size: 17.r,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 30.h),

            // Cancel and Save Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: Color(0xffcbd5e1)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),

                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: () async {
                        final String name = categoryNameTextEditingCtrl.text
                            .trim();

                        final String description = descriptionTextEditingCtrl
                            .text
                            .trim();

                        final String iconName =
                            selectedIcon ?? 'default_folder';

                        if (name.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Category name is required.'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                          return;
                        }

                        await ref
                            .read(categoryViewModelNotifier.notifier)
                            .addCategory(
                              name: name,
                              description: description.isEmpty
                                  ? null
                                  : description,
                              iconName: iconName,
                            );

                        if (!context.mounted) return;

                        Navigator.of(context).pop();
                      },

                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        backgroundColor: const Color(0xff2563eb),
                        foregroundColor: Colors.white,
                        elevation: 0,
                      ),

                      child: Text(
                        'Save Category',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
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
