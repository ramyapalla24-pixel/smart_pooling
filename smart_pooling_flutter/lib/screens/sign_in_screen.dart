// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'auth/login_screen.dart';

/// Auth gate that protects authenticated pages from unauthorized access.
///
/// Renders [LoginScreen] whenever the user is not signed in, and displays
/// [child] once a valid Serverpod authentication session exists.
class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    final signedIn = client.auth.isAuthenticated;
    if (signedIn != _isSignedIn && mounted) {
      setState(() {
        _isSignedIn = signedIn;
      });
    }
  }

  void _handleAuthenticated() {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      const SnackBar(
        content: Text(
          'Signed in successfully. Welcome to TrackShowX!',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.brandNavy,
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isSignedIn) {
      return widget.child;
    }

    return LoginScreen(onAuthenticated: _handleAuthenticated);
  }
}
