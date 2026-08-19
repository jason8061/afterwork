import 'package:flutter/material.dart';

import '../screens/create_account/createaccount.dart';
import '../screens/login/login_screen.dart';

/// Route names for the app. Single source of truth — see CLAUDE.md.
abstract final class AppRoutes {
  static const String login = '/login';
  static const String createAccount = '/create-account';
}

/// The app's route table. Screens are imported here; routes are never defined
/// inline inside a screen.
abstract final class AppRouters {
  static const String initialRoute = AppRoutes.login;

  static final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    AppRoutes.login: (_) => const LoginScreen(),
    AppRoutes.createAccount: (_) => const CreateAccountScreen(),
  };
}
