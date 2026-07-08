import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/widgets/commons/app_logo.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppLogo(),
        SizedBox(height: AppSpacing.md),
        Text("Portfolio", style: AppTextStyles.headline),
        SizedBox(height: AppSpacing.xs),
        Text(
          "Đăng nhập để theo dõi danh mục và giao dịch chứng khoán của bạn.",
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
