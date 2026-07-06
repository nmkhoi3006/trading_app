import 'package:flutter/material.dart';
import 'package:tradding_app/widgets/bottomNavBar/custom_nav_item.dart';

class CustomNavBarWidget extends StatelessWidget {
  const CustomNavBarWidget({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  static const navBarBackground = Color(0x01FFFFFF);

  static const items = [
    _NavItemData(Icons.home_outlined, 'Home'),
    _NavItemData(Icons.show_chart, 'Market'),
    _NavItemData(Icons.swap_horiz, 'Trade'),
    _NavItemData(Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: navBarBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x1AD1C6AB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onItemSelected(index),
            child: CustomNavItem(
              icon: item.icon,
              title: item.title,
              isSelected: selectedIndex == index,
            ),
          );
        }),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData(this.icon, this.title);

  final IconData icon;
  final String title;
}
