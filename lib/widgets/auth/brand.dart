import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/widgets/commons/app_logo.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        SizedBox(height: AppSpacing.md),

        AppLogo(),

        SizedBox(height: AppSpacing.sm),

        Text("Portfolio", style: AppTextStyles.headline),

        Text(
          "Chào mừng bạn đến với ứng dụng giao dịch chứng khoán",
          style: AppTextStyles.label,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
