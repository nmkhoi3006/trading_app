import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/services/remember_me_service.dart';
import 'package:tradding_app/widgets/auth/scocial_devider.dart';
import 'package:tradding_app/widgets/auth/social_button.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';
import 'package:tradding_app/widgets/commons/customer_text_field.dart';
import 'package:tradding_app/services/auth_service.dart';

class _LoginFormState extends State<LoginForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  Future<void> login() async {
    try {
      await AuthService.instance.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      await RememberMeService.saveRememberMe(rememberMe);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Đăng nhập thành công"),
          margin: const EdgeInsets.all(16),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 8,
        ),
      );

      // TODO: Chuyển sang HomePage
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Đăng nhập thất bại")),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Email hoặc số điện thoại", style: AppTextStyles.label),

            SizedBox(height: AppSpacing.xs),

            CustomerTextField(
              hintText: "name@example.com",
              prefixIcon: Icons.person,
              isPassword: false,
              controller: emailController,
            ),

            SizedBox(height: AppSpacing.md),

            Text("Mật khẩu", style: AppTextStyles.label),

            SizedBox(height: AppSpacing.xs),

            CustomerTextField(
              hintText: "Password",
              prefixIcon: Icons.lock,
              isPassword: true,
              controller: passwordController,
            ),

            SizedBox(height: AppSpacing.xl),

            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value ?? false;
                    });
                  },
                ),
                Text("Remember me", style: AppTextStyles.label),
              ],
            ),

            SizedBox(height: AppSpacing.md),

            AppButton(child: Text("Đăng nhập"), onTap: () => login()),

            SizedBox(height: AppSpacing.lg),

            ScocialDevider(),

            SizedBox(height: AppSpacing.lg),

            SocialButton(),
          ],
        ),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _LoginFormState();
  }
}
