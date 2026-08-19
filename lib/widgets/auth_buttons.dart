import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Full-width red submit button with a trailing arrow. The label sits in from
/// the left rather than centred, per the design.
class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.brandRed,
        foregroundColor: AppColors.onInk,
        elevation: 0,
        minimumSize: const Size.fromHeight(48),
        alignment: .centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        textStyle: AppFonts.style(weight: AppFonts.bold, fontSize: 15),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Flexible(child: Text(label, overflow: .ellipsis)),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward, size: 18),
        ],
      ),
    );
  }
}

/// Full-width outlined button carrying the Google mark.
class GoogleAuthButton extends StatelessWidget {
  const GoogleAuthButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.panel,
        foregroundColor: AppColors.ink,
        minimumSize: const Size.fromHeight(48),
        side: const BorderSide(color: AppColors.divider),
        // Same inset as the primary button, so the mark lines up with the
        // label above it.
        alignment: .centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        textStyle: AppFonts.style(weight: AppFonts.bold, fontSize: 14),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          // Both axes fixed — with only a height the render box falls back to
          // intrinsics and can blow out the row if the asset fails to resolve.
          const Image(
            image: AssetImage('assets/icons/google.png'),
            width: 22,
            height: 22,
          ),
          const SizedBox(width: 12),
          Flexible(child: Text(label, overflow: .ellipsis)),
        ],
      ),
    );
  }
}

/// Hairline rule above a prompt on the left and a red action link on the right.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.prompt,
    required this.actionLabel,
    required this.onPressed,
  });

  final String prompt;
  final String actionLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const Divider(color: AppColors.divider, thickness: 1, height: 1),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Flexible(
              child: Text(
                prompt,
                overflow: .ellipsis,
                style: AppFonts.style(fontSize: 13, color: AppColors.label),
              ),
            ),
            TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.brandRed,
                // Flush to the right edge, but still a 40px-tall tap target.
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 40),
                textStyle: AppFonts.style(
                  weight: AppFonts.bold,
                  fontSize: 13,
                ),
              ),
              child: Text(actionLabel),
            ),
          ],
        ),
      ],
    );
  }
}
