import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:merchant_inventory_vault/01_Presentation/footer/bottom_nav_bar.dart';
import 'package:merchant_inventory_vault/01_Presentation/dashboard/dashboard.dart';
import 'package:merchant_inventory_vault/01_Presentation/product%20list/product_list.dart';
import 'package:merchant_inventory_vault/01_Presentation/category/categories.dart';
import 'package:merchant_inventory_vault/01_Presentation/settings/settings.dart';
import 'package:merchant_inventory_vault/01_Presentation/backup_restore/backup_restore.dart';

const Color _navy = Color(0xFF101C50);
const Color _blue = Color(0xFF2453F5);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);
const Color _background = Color(0xFFFAFBFF);

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$feature will be available soon.')));
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Merchant Inventory Vault',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.inventory_2_rounded,
        color: _blue,
        size: 40,
      ),
      applicationLegalese: 'Inventory management made simple.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          'More',
          style: TextStyle(
            color: _navy,
            fontSize: 19.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // General Settings
            _sectionHeading('General'),

            SizedBox(height: 12.h),

            _buildOptionCard(
              children: [
                _MoreOptionTile(
                  icon: Icons.settings_outlined,
                  iconColor: _blue,
                  title: 'Settings',
                  subtitle: 'Language, currency and app preferences',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsPage()),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Data Management
            _sectionHeading('Data Management'),

            SizedBox(height: 12.h),

            _buildOptionCard(
              children: [
                _MoreOptionTile(
                  icon: Icons.cloud_sync_outlined,
                  iconColor: const Color(0xFF9333EA),
                  title: 'Backup & Restore',
                  subtitle: 'Export and restore your inventory data',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BackupRestorePage(),
                      ),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Support
            _sectionHeading('Support'),

            SizedBox(height: 12.h),

            _buildOptionCard(
              children: [
                _MoreOptionTile(
                  icon: Icons.help_outline_rounded,
                  iconColor: const Color(0xFF9333EA),
                  title: 'Help & Support',
                  subtitle: 'Get help using the application',
                  onTap: () {
                    _showComingSoon(context, 'Help & Support');
                  },
                ),

                _buildDivider(),

                _MoreOptionTile(
                  icon: Icons.info_outline_rounded,
                  iconColor: const Color(0xFF64748B),
                  title: 'About',
                  subtitle: 'App version and information',
                  onTap: () {
                    _showAbout(context);
                  },
                ),
              ],
            ),

            SizedBox(height: 24.h),

            Center(
              child: Text(
                'Merchant Inventory Vault',
                style: TextStyle(
                  color: _muted,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 5.h),

            Center(
              child: Text(
                'Version 1.0.0',
                style: TextStyle(
                  color: _muted.withValues(alpha: 0.7),
                  fontSize: 10.sp,
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Dashbord()),
              );
              break;

            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProductList()),
              );
              break;

            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Categories()),
              );
              break;

            case 3:
              // Already on More page
              break;
          }
        },
      ),
    );
  }

  Widget _sectionHeading(String title) {
    return Text(
      title,
      style: TextStyle(
        color: _navy,
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildOptionCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.025),
            blurRadius: 8.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 0.7,
      color: Color(0xFFEDF0F7),
      indent: 62,
    );
  }
}

// Reusable More menu item
class _MoreOptionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MoreOptionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 13.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: iconColor, size: 22.r),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: _navy,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    subtitle,
                    style: TextStyle(color: _muted, fontSize: 10.5.sp),
                  ),
                ],
              ),
            ),

            Icon(Icons.chevron_right_rounded, color: _muted, size: 21.r),
          ],
        ),
      ),
    );
  }
}
