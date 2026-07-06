import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/widgets/auth/scocial_devider.dart';
import 'package:tradding_app/widgets/auth/social_button.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';
import 'package:tradding_app/widgets/commons/customer_text_field.dart';
import 'package:tradding_app/services/auth_service.dart';

class _LoginFormState extends State<LoginForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login() async {
    print("Login button clicked");
    try {
      await AuthService.instance.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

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
