import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: 64,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(Icons.wallet),
    );
  }
}
