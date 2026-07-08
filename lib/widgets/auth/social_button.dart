import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            backgroundColor: AppColors.bgInputField,
            borderColor: AppColors.stroke,
            onTap: () {},

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/logo_fb.png', width: 22, height: 22),
                const SizedBox(width: AppSpacing.xs),
                const Text("Facebook", style: AppTextStyles.label),
              ],
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.md),

        Expanded(
          child: AppButton(
            backgroundColor: AppColors.bgInputField,
            borderColor: AppColors.stroke,
            onTap: () {},

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/logo_gg.png', width: 22, height: 22),
                const SizedBox(width: AppSpacing.xs),
                const Text("Google", style: AppTextStyles.label),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
