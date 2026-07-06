import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/services/auth_service.dart';
import 'package:tradding_app/services/remember_me_service.dart';
import 'package:tradding_app/widgets/commons/app_button.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Future<void> _handleLogout(BuildContext context) async {
    try {
      await RememberMeService.saveRememberMe(false);
      await AuthService.instance.logout();
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không thể đăng xuất. Vui lòng thử lại.')),
      );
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
