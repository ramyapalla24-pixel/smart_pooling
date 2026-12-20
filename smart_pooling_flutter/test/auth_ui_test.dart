// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pooling/screens/auth/forgot_password_screen.dart';
import 'package:smart_pooling/screens/auth/login_screen.dart';
import 'package:smart_pooling/screens/auth/register_screen.dart';
import 'package:smart_pooling/theme/app_theme.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: buildAppTheme(),
    themeMode: ThemeMode.dark,
    home: child,
  );
}

void main() {
  testWidgets(
    'LoginScreen renders fields, validates input, toggles password visibility, and navigates to Sign Up and Forgot Password',
    (tester) async {
      await tester.pumpWidget(_wrap(const LoginScreen()));

      expect(find.text('Welcome back'), findsOneWidget);
      expect(find.byKey(const Key('login_email_field')), findsOneWidget);
      expect(find.byKey(const Key('login_password_field')), findsOneWidget);
      expect(find.text('Forgot Password?'), findsOneWidget);
      expect(find.text('Sign in with Email OTP'), findsOneWidget);
      expect(find.text('Sign Up'), findsOneWidget);

      // Submit empty form shows validation errors.
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Email address is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);

      // Toggle password visibility.
      final passwordFieldBefore = tester.widget<TextField>(
        find.descendant(
          of: find.byKey(const Key('login_password_field')),
          matching: find.byType(TextField),
        ),
      );
      expect(passwordFieldBefore.obscureText, isTrue);

      await tester.tap(find.byKey(const Key('login_password_toggle')));
      await tester.pump();

      final passwordFieldAfter = tester.widget<TextField>(
        find.descendant(
          of: find.byKey(const Key('login_password_field')),
          matching: find.byType(TextField),
        ),
      );
      expect(passwordFieldAfter.obscureText, isFalse);

      // Navigate to Forgot Password.
      await tester.tap(find.byKey(const Key('forgot_password_button')));
      await tester.pumpAndSettle();
      expect(find.byType(ForgotPasswordScreen), findsOneWidget);
      expect(find.text('Forgot password?'), findsOneWidget);

      // Go back and navigate to Sign Up.
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Sign Up'));
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();
      expect(find.byType(RegisterScreen), findsOneWidget);
      expect(find.text('Create your account'), findsOneWidget);
    },
  );

  testWidgets(
    'RegisterScreen validates all fields, password strength, confirm mismatch, and toggles visibility',
    (tester) async {
      await tester.pumpWidget(_wrap(const RegisterScreen()));

      await tester.ensureVisible(
        find.byKey(const Key('register_submit_button')),
      );
      await tester.tap(find.byKey(const Key('register_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('Full name is required.'), findsOneWidget);
      expect(find.text('Email address is required.'), findsOneWidget);
      expect(find.text('Phone number is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);
      expect(find.text('Please confirm your password.'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('register_name_field')),
        'Kiran Verma',
      );
      await tester.enterText(
        find.byKey(const Key('register_email_field')),
        'bad-email',
      );
      await tester.enterText(
        find.byKey(const Key('register_phone_field')),
        '123',
      );
      await tester.enterText(
        find.byKey(const Key('register_password_field')),
        'Strong@2026',
      );
      await tester.enterText(
        find.byKey(const Key('register_confirm_password_field')),
        'Mismatch@2026',
      );
      await tester.ensureVisible(
        find.byKey(const Key('register_submit_button')),
      );
      await tester.tap(find.byKey(const Key('register_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid email address.'), findsOneWidget);
      expect(
        find.text('Enter a valid phone number (10 to 15 digits).'),
        findsOneWidget,
      );
      expect(find.text('Passwords do not match.'), findsOneWidget);

      // Toggle confirm password visibility.
      final confirmBefore = tester.widget<TextField>(
        find.descendant(
          of: find.byKey(const Key('register_confirm_password_field')),
          matching: find.byType(TextField),
        ),
      );
      expect(confirmBefore.obscureText, isTrue);

      await tester.ensureVisible(
        find.byKey(const Key('register_confirm_password_toggle')),
      );
      await tester.tap(
        find.byKey(const Key('register_confirm_password_toggle')),
      );
      await tester.pump();

      final confirmAfter = tester.widget<TextField>(
        find.descendant(
          of: find.byKey(const Key('register_confirm_password_field')),
          matching: find.byType(TextField),
        ),
      );
      expect(confirmAfter.obscureText, isFalse);
    },
  );
}
