import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';

class CustomNavItem extends StatelessWidget {
  const CustomNavItem({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
  });

  final IconData icon;
  final String title;
  final bool isSelected;

  static const selectedBackground = Color(0xFF584709);
  static const selectedColor = Color(0xFFCEB76F);
  static const unselectedColor = Color(0xFFD1C6AB);
  static const unselectedBackground = Color(0x01FFFFFF);

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? selectedColor : unselectedColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isSelected ? selectedBackground : unselectedBackground,
        borderRadius: BorderRadius.circular(AppSpacing.xxl),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 1),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
