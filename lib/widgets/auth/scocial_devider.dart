import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';

class ScocialDevider extends StatelessWidget {
  const ScocialDevider({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.stroke, thickness: 1)),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Hoặc đăng nhập với',
            style: TextStyle(color: AppColors.text40),
          ),
        ),

        Expanded(child: Divider(color: AppColors.stroke, thickness: 1)),
      ],
    );
  }
}
