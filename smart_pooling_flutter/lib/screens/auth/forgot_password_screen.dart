// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/auth_validators.dart';
import 'auth_widgets.dart';

enum _ResetStep {
  requestCode,
  verifyCode,
  newPassword,
  completed,
}

/// Three-step password reset flow backed by Serverpod's `EmailIdpEndpoint`.
class ForgotPasswordScreen extends StatefulWidget {
  final String initialEmail;

  const ForgotPasswordScreen({
    super.key,
    this.initialEmail = '',
  });

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _requestFormKey = GlobalKey<FormState>();
  final _verifyFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  _ResetStep _step = _ResetStep.requestCode;
  UuidValue? _resetRequestId;
  String? _finishToken;

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _errorMessage;
  String? _infoMessage;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorMessage = null;
      _infoMessage = null;
    });

    if (_step == _ResetStep.requestCode &&
        !(_requestFormKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      final requestId = await AuthService.startPasswordReset(
        email: _emailController.text,
      );
      if (!mounted) return;
      setState(() {
        _resetRequestId = requestId;
        _step = _ResetStep.verifyCode;
        _infoMessage =
            'If an account exists for ${_emailController.text.trim()}, a verification code has been sent.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = formatAuthError(e));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _verifyCode() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorMessage = null;
      _infoMessage = null;
    });

    if (!(_verifyFormKey.currentState?.validate() ?? false)) {
      return;
    }
    final requestId = _resetRequestId;
    if (requestId == null) {
      setState(() => _step = _ResetStep.requestCode);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final token = await AuthService.verifyPasswordResetCode(
        passwordResetRequestId: requestId,
        verificationCode: _codeController.text,
      );
      if (!mounted) return;
      setState(() {
        _finishToken = token;
        _step = _ResetStep.newPassword;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = formatAuthError(e));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _saveNewPassword() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorMessage = null;
      _infoMessage = null;
    });

    if (!(_passwordFormKey.currentState?.validate() ?? false)) {
      return;
    }
    final token = _finishToken;
    if (token == null) {
      setState(() => _step = _ResetStep.requestCode);
      return;
    }

    setState(() => _isLoading = true);
    try {
      await AuthService.finishPasswordReset(
        finishPasswordResetToken: token,
        newPassword: _passwordController.text,
      );
      if (!mounted) return;
      setState(() => _step = _ResetStep.completed);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = formatAuthError(e));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (title, subtitle) = switch (_step) {
      _ResetStep.requestCode => (
        'Forgot password?',
        'Enter your registered email and we will send a verification code.',
      ),
      _ResetStep.verifyCode => (
        'Verify reset code',
        'Enter the code sent to ${_emailController.text.trim()}.',
      ),
      _ResetStep.newPassword => (
        'Set a new password',
        'Choose a strong password to secure your Smart Pooling account.',
      ),
      _ResetStep.completed => (
        'Password updated',
        'Your password has been reset. You can now sign in with your new password.',
      ),
    };

    return AuthScaffold(
      title: title,
      subtitle: subtitle,
      onBack: _isLoading ? null : () => Navigator.of(context).maybePop(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_errorMessage != null) ...[
            AuthBanner(message: _errorMessage!),
            const SizedBox(height: 16),
          ],
          if (_infoMessage != null) ...[
            AuthBanner(message: _infoMessage!, isError: false),
            const SizedBox(height: 16),
          ],
          switch (_step) {
            _ResetStep.requestCode => _buildRequestForm(),
            _ResetStep.verifyCode => _buildVerifyForm(),
            _ResetStep.newPassword => _buildNewPasswordForm(),
            _ResetStep.completed => _buildCompletedView(),
          },
        ],
      ),
    );
  }

  Widget _buildRequestForm() {
    return Form(
      key: _requestFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _emailController,
            enabled: !_isLoading,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            validator: AuthValidators.validateEmail,
            onFieldSubmitted: (_) => _sendCode(),
            decoration: const InputDecoration(
              labelText: 'Email address',
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          const SizedBox(height: 20),
          AuthPrimaryButton(
            label: 'Send Verification Code',
            icon: Icons.send_rounded,
            isLoading: _isLoading,
            onPressed: _sendCode,
          ),
        ],
      ),
    );
  }

  Widget _buildVerifyForm() {
    return Form(
      key: _verifyFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _codeController,
            enabled: !_isLoading,
            textInputAction: TextInputAction.done,
            validator: AuthValidators.validateVerificationCode,
            onFieldSubmitted: (_) => _verifyCode(),
            decoration: const InputDecoration(
              labelText: 'Verification code',
              hintText: 'Enter the code from your email',
              prefixIcon: Icon(Icons.pin_outlined),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _isLoading ? null : _sendCode,
              child: const Text('Resend code'),
            ),
          ),
          const SizedBox(height: 12),
          AuthPrimaryButton(
            label: 'Verify Code',
            icon: Icons.verified_outlined,
            isLoading: _isLoading,
            onPressed: _verifyCode,
          ),
        ],
      ),
    );
  }

  Widget _buildNewPasswordForm() {
    return Form(
      key: _passwordFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _passwordController,
            enabled: !_isLoading,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            validator: AuthValidators.validatePassword,
            decoration: InputDecoration(
              labelText: 'New password',
              hintText: 'Create a strong password',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          PasswordRequirementsChecklist(password: _passwordController.text),
          const SizedBox(height: 14),
          TextFormField(
            controller: _confirmPasswordController,
            enabled: !_isLoading,
            obscureText: _obscureConfirmPassword,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _saveNewPassword(),
            validator: (v) => AuthValidators.validateConfirmPassword(
              _passwordController.text,
              v,
            ),
            decoration: InputDecoration(
              labelText: 'Confirm new password',
              hintText: 'Re-enter your new password',
              prefixIcon: const Icon(Icons.lock_reset_rounded),
              suffixIcon: IconButton(
                tooltip: _obscureConfirmPassword
                    ? 'Show password'
                    : 'Hide password',
                onPressed: () {
                  setState(
                    () => _obscureConfirmPassword = !_obscureConfirmPassword,
                  );
                },
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          AuthPrimaryButton(
            label: 'Reset Password',
            icon: Icons.check_rounded,
            isLoading: _isLoading,
            onPressed: _saveNewPassword,
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(
          child: CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.successBg,
            child: Icon(
              Icons.check_circle_rounded,
              color: AppColors.success,
              size: 38,
            ),
          ),
        ),
        const SizedBox(height: 20),
        AuthPrimaryButton(
          label: 'Back to Sign In',
          icon: Icons.login_rounded,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
