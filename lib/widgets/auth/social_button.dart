import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
                Image.asset('assets/logo_fb.png'),
                SizedBox(width: 8),
                Text("Facebook"),
              ],
            ),
          ),
        ),

        SizedBox(width: AppSpacing.md),

        Expanded(
          child: AppButton(
            backgroundColor: AppColors.bgInputField,
            borderColor: AppColors.stroke,
            onTap: () {},

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/logo_gg.png'),
                SizedBox(width: 8),
                Text("Google"),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
