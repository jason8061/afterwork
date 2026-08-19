import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../routers/app_routers.dart';
import '../../theme/app_colors.dart';
import '../../widgets/auth_buttons.dart';
import '../../widgets/brand_header.dart';
import '../../widgets/labeled_field.dart';
import '../../widgets/or_divider.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  /// Pops back to login when pushed from it, and falls back to replacing the
  /// route when this screen was opened directly.
  void _goToLogin() {
    final NavigatorState navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(AppRoutes.login);
    }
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
                  text: 'CREATE ACCOUNT',
                  style: TextStyle(color: AppColors.onInk),
                ),
                subtitle: 'Start turning your work into proof.',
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
                      textInputAction: .next,
                    ),
                    const SizedBox(height: 18),
                    LabeledField(
                      label: 'CONFIRM',
                      hintText: '••••••••',
                      controller: _confirmController,
                      obscureText: true,
                      textInputAction: .done,
                    ),
                    const SizedBox(height: 24),
                    PrimaryActionButton(
                      label: 'Create account',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    const OrDivider(),
                    const SizedBox(height: 24),
                    GoogleAuthButton(
                      label: 'Sign up with Google',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    AuthFooterLink(
                      prompt: 'Already have an account?',
                      actionLabel: 'Log in',
                      onPressed: _goToLogin,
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
