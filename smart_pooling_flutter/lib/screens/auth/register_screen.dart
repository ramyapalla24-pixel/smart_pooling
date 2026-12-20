// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/auth_validators.dart';
import 'auth_widgets.dart';

/// Registration screen collecting Full Name, Email, Phone, Password, and
/// Confirm Password with live validation and backend duplicate-email checks.
class RegisterScreen extends StatefulWidget {
  final VoidCallback? onAuthenticated;

  const RegisterScreen({super.key, this.onAuthenticated});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  UserRole _selectedRole = UserRole.passenger;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  String? _errorMessage;
  String? _serverEmailError;
  String? _serverField;
  String? _serverFieldError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _clearServerErrorFor(String field) {
    if (_serverField == field ||
        (field == 'email' && _serverEmailError != null)) {
      setState(() {
        if (field == 'email') _serverEmailError = null;
        if (_serverField == field) {
          _serverField = null;
          _serverFieldError = null;
        }
      });
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorMessage = null;
      _serverEmailError = null;
      _serverField = null;
      _serverFieldError = null;
    });

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      await AuthService.register(
        fullName: _fullNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
        role: _selectedRole,
      );
      if (!mounted) return;
      widget.onAuthenticated?.call();
      Navigator.of(context).popUntil((route) => route.isFirst);
    } on AccountException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
        if (e.code == AccountErrorCode.emailAlreadyExists ||
            e.field == 'email') {
          _serverEmailError = e.message;
        } else if (e.field != null) {
          _serverField = e.field;
          _serverFieldError = e.message;
        }
      });
      _formKey.currentState?.validate();
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = formatAuthError(e));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create your account',
      subtitle:
          'Join TrackShowX for reliable rides and smart backup protection.',
      onBack: _isLoading ? null : () => Navigator.of(context).maybePop(),
      footer: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'Already have an account?',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          TextButton(
            onPressed: _isLoading
                ? null
                : () => Navigator.of(context).maybePop(),
            child: const Text('Sign In'),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_errorMessage != null) ...[
              AuthBanner(message: _errorMessage!),
              const SizedBox(height: 16),
            ],
            const Text(
              'Select your primary role',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<UserRole>(
              key: const Key('register_role_selector'),
              segments: const [
                ButtonSegment(
                  value: UserRole.passenger,
                  label: Text('Passenger'),
                  icon: Icon(Icons.person_outline_rounded, size: 18),
                ),
                ButtonSegment(
                  value: UserRole.driver,
                  label: Text('Driver'),
                  icon: Icon(Icons.directions_car_rounded, size: 18),
                ),
              ],
              selected: {_selectedRole},
              onSelectionChanged: _isLoading
                  ? null
                  : (sel) => setState(() => _selectedRole = sel.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('register_name_field'),
              controller: _fullNameController,
              enabled: !_isLoading,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              onChanged: (_) => _clearServerErrorFor('fullName'),
              validator: (v) =>
                  AuthValidators.validateFullName(v) ??
                  (_serverField == 'fullName' ? _serverFieldError : null),
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const Key('register_email_field'),
              controller: _emailController,
              enabled: !_isLoading,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              onChanged: (_) => _clearServerErrorFor('email'),
              validator: (v) =>
                  AuthValidators.validateEmail(v) ?? _serverEmailError,
              decoration: const InputDecoration(
                labelText: 'Email address',
                hintText: 'you@example.com',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const Key('register_phone_field'),
              controller: _phoneController,
              enabled: !_isLoading,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              onChanged: (_) => _clearServerErrorFor('phone'),
              validator: (v) =>
                  AuthValidators.validatePhone(v) ??
                  (_serverField == 'phone' ? _serverFieldError : null),
              decoration: const InputDecoration(
                labelText: 'Phone number',
                hintText: '+91 98765 43210',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const Key('register_password_field'),
              controller: _passwordController,
              enabled: !_isLoading,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
              onChanged: (_) {
                _clearServerErrorFor('password');
                setState(() {});
              },
              validator: (v) =>
                  AuthValidators.validatePassword(v) ??
                  (_serverField == 'password' ? _serverFieldError : null),
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Create a strong password',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  key: const Key('register_password_toggle'),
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
              key: const Key('register_confirm_password_field'),
              controller: _confirmPasswordController,
              enabled: !_isLoading,
              obscureText: _obscureConfirmPassword,
              textInputAction: TextInputAction.done,
              onChanged: (_) => _clearServerErrorFor('confirmPassword'),
              onFieldSubmitted: (_) => _submit(),
              validator: (v) =>
                  AuthValidators.validateConfirmPassword(
                    _passwordController.text,
                    v,
                  ) ??
                  (_serverField == 'confirmPassword'
                      ? _serverFieldError
                      : null),
              decoration: InputDecoration(
                labelText: 'Confirm Password',
                hintText: 'Re-enter your password',
                prefixIcon: const Icon(Icons.lock_reset_rounded),
                suffixIcon: IconButton(
                  key: const Key('register_confirm_password_toggle'),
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
            const SizedBox(height: 22),
            AuthPrimaryButton(
              key: const Key('register_submit_button'),
              label: 'Create Account',
              icon: Icons.person_add_alt_1_rounded,
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
