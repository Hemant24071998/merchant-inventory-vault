import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/02_viewmodel/settings/app_preference_provider.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _background = Color(0xFFFAFBFF);

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(appPreferencesProvider);

    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.82,
      backgroundColor: _background,
      child: SafeArea(
        child: Column(
          children: [
            // Drawer header.
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(20.w, 25.h, 20.w, 22.h),
              color: _navy,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    color: Colors.white,
                    size: 36.r,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Merchant Inventory Vault',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Manage your inventory',
                    style: TextStyle(color: Colors.white70, fontSize: 11.sp),
                  ),
                ],
              ),
            ),

            // Drawer navigation and preferences.
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                children: [
                  Divider(height: 24.h, color: const Color(0xFFE6EAF0)),

                  Padding(
                    padding: EdgeInsets.fromLTRB(18.w, 5.h, 18.w, 8.h),
                    child: Text(
                      'PREFERENCES',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  // LANGUAGE SELECTION.
                  ExpansionTile(
                    leading: const Icon(Icons.language_rounded, color: _blue),
                    title: Text(
                      'Language',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      preferences.language.label,
                      style: TextStyle(color: _muted, fontSize: 11.sp),
                    ),
                    children: [
                      RadioGroup<AppLanguage>(
                        groupValue: preferences.language,
                        onChanged: (value) {
                          if (value != null) {
                            ref
                                .read(appPreferencesProvider.notifier)
                                .changeLanguage(value);
                          }
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: AppLanguage.values.map((language) {
                            return RadioListTile<AppLanguage>(
                              value: language,
                              activeColor: _blue,
                              title: Text(
                                language.label,
                                style: TextStyle(fontSize: 13.sp),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),

                  // CURRENCY SELECTION.
                  ExpansionTile(
                    leading: const Icon(
                      Icons.currency_exchange_rounded,
                      color: _blue,
                    ),
                    title: Text(
                      'Currency',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      preferences.currency.label,
                      style: TextStyle(color: _muted, fontSize: 11.sp),
                    ),
                    children: [
                      RadioGroup<AppCurrency>(
                        groupValue: preferences.currency,
                        onChanged: (value) {
                          if (value != null) {
                            ref
                                .read(appPreferencesProvider.notifier)
                                .changeCurrency(value);
                          }
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: AppCurrency.values.map((currency) {
                            return RadioListTile<AppCurrency>(
                              value: currency,
                              activeColor: _blue,
                              title: Text(
                                currency.label,
                                style: TextStyle(fontSize: 13.sp),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Drawer footer.
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.r),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE6EAF0))),
              ),
              child: Text(
                'Merchant Inventory Vault',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, fontSize: 10.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Navigation menu item.
  Widget _navigationTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    return ListTile(
      leading: Icon(icon, color: _muted),
      title: Text(
        title,
        style: TextStyle(
          color: _navy,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, route);
      },
    );
  }
}

// Reusable hamburger button.
class AppDrawerButton extends StatelessWidget {
  const AppDrawerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (drawerContext) {
        return IconButton(
          tooltip: 'Open menu',
          onPressed: () {
            Scaffold.of(drawerContext).openDrawer();
          },
          icon: Icon(Icons.menu_rounded, size: 24.r, color: _navy),
        );
      },
    );
  }
}
