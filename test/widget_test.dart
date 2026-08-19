// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:craft_proof/main.dart';
import 'package:craft_proof/screens/create_account/createaccount.dart';
import 'package:craft_proof/screens/login/login_screen.dart';

void main() {
  testWidgets('App starts on the login screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the initial route resolves to the login screen.
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Login screen renders the form and strapline', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Log in to keep building proof.'), findsOneWidget);
    expect(find.text('EMAIL'), findsOneWidget);
    expect(find.text('PASSWORD'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('Login screen renders the sign-in actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('OR'), findsOneWidget);
    expect(find.text('Sign in with Google'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('New to CraftProof?'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('Create account link navigates, and Log in returns', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // The footer sits below the default 800x600 test viewport.
    await tester.ensureVisible(find.text('Create account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.byType(CreateAccountScreen), findsOneWidget);
    expect(find.text('CONFIRM'), findsOneWidget);
    expect(find.text('Sign up with Google'), findsOneWidget);
    expect(find.text('Already have an account?'), findsOneWidget);

    await tester.ensureVisible(find.text('Log in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(CreateAccountScreen), findsNothing);
  });
}
