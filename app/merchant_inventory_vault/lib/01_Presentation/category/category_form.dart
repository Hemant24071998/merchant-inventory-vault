import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// view model
import 'package:merchant_inventory_vault/02_viewmodel/categoryviewmodel/category_viewmodel.dart';
import 'package:merchant_inventory_vault/03_repository/categoryrepository/category_repo.dart';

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

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_outlined),
        title: Text(
          "Add Category",
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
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
                    hint: Text("Flour"),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15.0.h,
                      horizontal: 15.0.w,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Description(Optional)",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 3.h),
                TextField(
                  controller: descriptionTextEditingCtrl,
                  decoration: InputDecoration(
                    hint: Text("All Types of flour products"),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15.0.h,
                      horizontal: 15.0.w,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "choose icon",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 5,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.0,
              children: [
                Image.asset('assets/Category_icons_v1/wheat_icon_128x128.png'),
                Image.asset('assets/Category_icons_v1/leaf_green.png'),
                Image.asset('assets/Category_icons_v1/carrot_orange.png'),
                Image.asset('assets/Category_icons_v1/cart_blue.png'),
                Image.asset('assets/Category_icons_v1/chef_green.png'),
                Image.asset('assets/Category_icons_v1/grain_orange.png'),
                Image.asset('assets/Category_icons_v1/can_green.png'),
                Image.asset('assets/Category_icons_v1/jar_purple.png'),
                Image.asset('assets/Category_icons_v1/bottle_orange.png'),
                Image.asset('assets/Category_icons_v1/fish_blue.png'),
                Image.asset('assets/Category_icons_v1/meat_red.png'),
                Image.asset('assets/Category_icons_v1/cupcake_pink.png'),
                Image.asset('assets/Category_icons_v1/gift_purple.png'),
                Image.asset('assets/Category_icons_v1/snack_orange.png'),
                Image.asset('assets/Category_icons_v1/cup_green.png'),
                Image.asset('assets/Category_icons_v1/apple_green.png'),
                Image.asset('assets/Category_icons_v1/candy_pink.png'),
                Image.asset('assets/Category_icons_v1/snowflake_blue.png'),
                Image.asset('assets/Category_icons_v1/paw_brown.png'),
                Image.asset('assets/Category_icons_v1/trash_red.png'),
              ],
            ),
            SizedBox(height: 30.h),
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
                        side: BorderSide(color: const Color(0xffcbd5e1)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight:
                              FontWeight.w600, // Semi-bold typography look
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
                            .read(categoryViewModelProvider.notifier)
                            .addCategory(
                              name: name,
                              description: description.isEmpty
                                  ? null
                                  : description,
                              iconName: iconName,
                            );

                        if (context.mounted) {
                          categoryNameTextEditingCtrl.clear();
                          descriptionTextEditingCtrl.clear();
                          Navigator.of(context).pop();
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: const Color(0xffcbd5e1)),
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
                          fontWeight:
                              FontWeight.w600, // Semi-bold typography look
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
