import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/provider/auth_provider.dart';
import 'package:tradding_app/widgets/auth/scocial_devider.dart';
import 'package:tradding_app/widgets/auth/social_button.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';
import 'package:tradding_app/widgets/commons/customer_text_field.dart';

class _LoginFormState extends State<LoginForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<AuthProvider>().loadRememberMe();
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rememberMe = context.watch<AuthProvider>().rememberMe;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.stroke),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Email hoặc số điện thoại", style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),

            CustomerTextField(
              hintText: "name@example.com",
              prefixIcon: Icons.person_outline,
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
            ),

            const SizedBox(height: AppSpacing.md),
            const Text("Mật khẩu", style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),

            CustomerTextField(
              hintText: "Nhập mật khẩu",
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              controller: passwordController,
            ),

            const SizedBox(height: AppSpacing.md),

            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  activeColor: AppColors.primary,
                  checkColor: AppColors.background,
                  onChanged: (value) {
                    context.read<AuthProvider>().setRememberMe(value ?? false);
                  },
                ),
                const Expanded(
                  child: Text("Ghi nhớ đăng nhập", style: AppTextStyles.label),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 40),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text("Quên mật khẩu?"),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            AppButton(
              onTap: _isSubmitting ? null : _handleLogin,
              child: _isSubmitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: AppColors.background,
                      ),
                    )
                  : const Text(
                      "Đăng nhập",
                      style: TextStyle(
                        color: AppColors.background,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),

            const SizedBox(height: AppSpacing.lg),

            const ScocialDevider(),

            const SizedBox(height: AppSpacing.lg),

            const SocialButton(),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showError("Vui lòng nhập email/số điện thoại và mật khẩu.");
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final auth = context.read<AuthProvider>();
    final success = await auth.login(email: email, password: password);

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    if (!success) {
      _showError(auth.errorMessage ?? "Đăng nhập thất bại");
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppSpacing.md),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LoginFormState();
  }
}
