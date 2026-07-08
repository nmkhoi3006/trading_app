import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';

class ScocialDevider extends StatelessWidget {
  const ScocialDevider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: AppColors.stroke)),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Hoặc đăng nhập với',
            style: TextStyle(color: AppColors.text40),
          ),
        ),

        Expanded(child: Divider(color: AppColors.stroke)),
      ],
    );
  }
}
