import 'package:flutter/material.dart';
import 'package:tradding_app/core/constants/app_colors.dart';
import 'package:tradding_app/core/constants/app_radius.dart';
import 'package:tradding_app/core/constants/app_spacing.dart';
import 'package:tradding_app/core/theme/app_text_theme.dart';

class _CustomerTextFieldState extends State<CustomerTextField> {
  late bool _obscureText;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: Color(0xFF161B22),
        border: Border.all(color: AppColors.stroke, width: 1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),

      child: Row(
        children: [
          Icon(widget.prefixIcon, color: AppColors.text),

          SizedBox(width: AppSpacing.md),

          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: _obscureText,
              style: AppTextStyles.textInputField,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: widget.hintText,
                hintStyle: TextStyle(color: AppColors.text40),
              ),
            ),
          ),

          if (widget.isPassword)
            IconButton(
              splashRadius: 20,
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
              icon: Icon(
                _obscureText
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.text,
              ),
            ),
        ],
      ),
    );
  }
}

class CustomerTextField extends StatefulWidget {
  const CustomerTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.controller,
    this.keyboardType,
    this.isPassword = false,
  });

  final String hintText;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  final bool isPassword;

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _CustomerTextFieldState();
  }
}
