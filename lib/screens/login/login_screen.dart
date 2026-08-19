import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../routers/app_routers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/auth_buttons.dart';
import '../../widgets/brand_header.dart';
import '../../widgets/labeled_field.dart';
import '../../widgets/or_divider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // The header bleeds under the status bar, so its icons need to be light.
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              const BrandHeader(
                title: TextSpan(
                  children: [
                    TextSpan(
                      text: 'CRAFT',
                      style: TextStyle(color: AppColors.onInk),
                    ),
                    TextSpan(
                      text: 'PROOF',
                      style: TextStyle(color: AppColors.brandRed),
                    ),
                  ],
                ),
                subtitle: 'Log in to keep building proof.',
              ),
              Container(height: 3, color: AppColors.brandRed),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                child: Column(
                  // Stretch so the buttons run the full content width.
                  crossAxisAlignment: .stretch,
                  children: [
                    LabeledField(
                      label: 'EMAIL',
                      hintText: 'you@business.com',
                      controller: _emailController,
                      keyboardType: .emailAddress,
                      textInputAction: .next,
                    ),
                    const SizedBox(height: 18),
                    LabeledField(
                      label: 'PASSWORD',
                      hintText: '••••••••',
                      controller: _passwordController,
                      obscureText: true,
                      textInputAction: .done,
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: .centerRight,
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.brandRed,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          // Deliberately louder than the theme's w500 default
                          // for text buttons — here the link reads as emphasis.
                          textStyle: AppFonts.style(
                            weight: AppFonts.bold,
                            fontSize: 13,
                          ),
                        ),
                        child: const Text('Forgot password?'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    PrimaryActionButton(label: 'Log in', onPressed: () {}),
                    const SizedBox(height: 24),
                    const OrDivider(),
                    const SizedBox(height: 24),
                    GoogleAuthButton(
                      label: 'Sign in with Google',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    AuthFooterLink(
                      prompt: 'New to CraftProof?',
                      actionLabel: 'Create account',
                      onPressed: () => Navigator.pushNamed(
                        context,
                        AppRoutes.createAccount,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
