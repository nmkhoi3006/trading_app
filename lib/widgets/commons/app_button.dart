import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.child,
    this.onTap,
    this.backgroundColor = AppColors.primary,
    this.borderColor,
    this.width = double.infinity,
    this.height = 56,
    this.borderRadius,
  });

  final Widget child;

  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color? borderColor;
  final double? width;
  final double height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(AppRadius.md);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: radius,
            border: borderColor == null
                ? null
                : Border.all(color: borderColor!),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
