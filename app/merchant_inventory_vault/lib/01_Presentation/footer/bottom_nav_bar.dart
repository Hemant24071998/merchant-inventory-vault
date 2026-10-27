import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 0,
      selectedItemColor: Colors.blue,
      unselectedItemColor: const Color(0xFF64748B),
      selectedFontSize: 11.sp,
      unselectedFontSize: 11.sp,
      iconSize: 24.sp,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.house),
          activeIcon: Icon(LucideIcons.house),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.package2),
          activeIcon: Icon(LucideIcons.package2),
          label: 'Products',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.layoutGrid),
          activeIcon: Icon(LucideIcons.layoutGrid),
          label: 'Categories',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.ellipsis),
          activeIcon: Icon(LucideIcons.ellipsis),
          label: 'More',
        ),
      ],
    );
  }
}
