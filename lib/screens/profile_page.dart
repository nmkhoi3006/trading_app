import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/provider/auth_provider.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Future<void> _handleLogout(BuildContext context) async {
    try {
      await context.read<AuthProvider>().setRememberMe(false);

      await context.read<AuthProvider>().logout();
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Không thể đăng xuất")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(AppSpacing.md),
      child: Center(
        child: AppButton(
          backgroundColor: Colors.red,
          onTap: () => _handleLogout(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.exit_to_app),
              SizedBox(width: AppSpacing.xs),
              Text("Đăng xuất"),
            ],
          ),
        ),
      ),
    );
  }
}
