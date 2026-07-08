import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';
import 'package:tradding_app/provider/auth_provider.dart';
import 'package:tradding_app/widgets/auth/brand.dart';
import 'package:tradding_app/widgets/auth/scocial_devider.dart';
import 'package:tradding_app/widgets/auth/social_button.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';
import 'package:tradding_app/widgets/commons/customer_text_field.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool acceptedTerms = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.surface, AppColors.background],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Brand(),
                    const SizedBox(height: AppSpacing.xxl),
                    _SignUpForm(
                      nameController: nameController,
                      emailController: emailController,
                      passwordController: passwordController,
                      onSubmit: _handleSignUp,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Đã có tài khoản?",
                          style: TextStyle(color: Colors.white70),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Đăng nhập",
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleSignUp() async {
    final success = await context.read<AuthProvider>().register(
      displayName: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    if (!mounted) return;

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.read<AuthProvider>().errorMessage ?? "Đăng ký thất bại",
          ),
        ),
      );
    }

    if (success) Navigator.pop(context);
  }
}

class _SignUpForm extends StatelessWidget {
  const _SignUpForm({
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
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
            const Text("Họ và tên", style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            CustomerTextField(
              hintText: "Nguyen Van A",
              prefixIcon: Icons.person_outline,
              controller: nameController,
            ),
            const SizedBox(height: AppSpacing.md),
            const Text("Email", style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            CustomerTextField(
              hintText: "name@example.com",
              prefixIcon: Icons.mail_outline,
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

            AppButton(
              onTap: onSubmit,
              child: const Text(
                "Đăng ký",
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
}
