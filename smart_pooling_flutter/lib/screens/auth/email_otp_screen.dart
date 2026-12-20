// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../utils/auth_validators.dart';
import 'auth_widgets.dart';

/// Passwordless Email OTP login screen powered by Serverpod's built-in
/// `EmailOtpSignInWidget` and `EmailIdpEndpoint`.
class EmailOtpScreen extends StatefulWidget {
  final VoidCallback? onAuthenticated;

  const EmailOtpScreen({super.key, this.onAuthenticated});

  @override
  State<EmailOtpScreen> createState() => _EmailOtpScreenState();
}

class _EmailOtpScreenState extends State<EmailOtpScreen> {
  String? _errorMessage;

  void _handleAuthenticated() {
    if (!mounted) return;
    widget.onAuthenticated?.call();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _handleError(Object error) {
    if (!mounted) return;
    setState(() => _errorMessage = formatAuthError(error));
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Sign in with Email OTP',
      subtitle:
          'Enter your email to receive a one-time 6-digit verification code.',
      onBack: () => Navigator.of(context).maybePop(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_errorMessage != null) ...[
            AuthBanner(message: _errorMessage!),
            const SizedBox(height: 12),
          ],
          EmailOtpSignInWidget(
            client: client,
            allowPasswordSignIn: false,
            onAuthenticated: _handleAuthenticated,
            onError: _handleError,
          ),
        ],
      ),
    );
  }
}
