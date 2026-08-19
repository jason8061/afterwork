import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// A field with its label set beside it rather than above, per the design.
class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;

  /// Wide enough for PASSWORD at the default text scale; the label wraps
  /// rather than overflowing if the user scales text up.
  static const double _labelWidth = 92;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .center,
      children: [
        SizedBox(
          width: _labelWidth,
          child: Text(
            label,
            style: AppFonts.style(
              weight: AppFonts.bold,
              fontSize: 11,
              letterSpacing: 0.8,
              color: AppColors.label,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            obscureText: obscureText,
            decoration: InputDecoration(hintText: hintText),
          ),
        ),
      ],
    );
  }
}
