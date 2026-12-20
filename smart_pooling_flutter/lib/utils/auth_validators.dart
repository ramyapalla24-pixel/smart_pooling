import 'dart:async';
import 'dart:io';

import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

/// Breakdown of password rule checks for live UI feedback.
class PasswordRuleStatus {
  final bool hasMinLength;
  final bool hasUppercase;
  final bool hasLowercase;
  final bool hasDigit;
  final bool hasSpecial;

  const PasswordRuleStatus({
    required this.hasMinLength,
    required this.hasUppercase,
    required this.hasLowercase,
    required this.hasDigit,
    required this.hasSpecial,
  });

  bool get isValid =>
      hasMinLength && hasUppercase && hasLowercase && hasDigit && hasSpecial;

  factory PasswordRuleStatus.evaluate(String password) {
    return PasswordRuleStatus(
      hasMinLength: password.length >= 8,
      hasUppercase: RegExp(r'[A-Z]').hasMatch(password),
      hasLowercase: RegExp(r'[a-z]').hasMatch(password),
      hasDigit: RegExp(r'\d').hasMatch(password),
      hasSpecial: RegExp(r'[^a-zA-Z0-9]').hasMatch(password),
    );
  }
}

/// Client-side validators mirroring `AccountValidator` on the Serverpod backend.
class AuthValidators {
  AuthValidators._();

  static final RegExp _namePattern = RegExp(r"^[a-zA-Z][a-zA-Z\s.'-]{1,79}$");
  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _phoneAllowedChars = RegExp(r'^\+?[\d\s\-()]+$');

  static String? validateFullName(String? value) {
    final normalized = (value ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) {
      return 'Full name is required.';
    }
    if (normalized.length < 2 || normalized.length > 80) {
      return 'Full name must be between 2 and 80 characters.';
    }
    if (!_namePattern.hasMatch(normalized)) {
      return 'Enter a valid full name using letters and spaces only.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    if (normalized.isEmpty) {
      return 'Email address is required.';
    }
    if (normalized.length > 254 || !_emailPattern.hasMatch(normalized)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Phone number is required.';
    }
    if (!_phoneAllowedChars.hasMatch(trimmed)) {
      return 'Use only digits, spaces, +, -, and ().';
    }
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 15) {
      return 'Enter a valid phone number (10 to 15 digits).';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'Password is required.';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (password.length > 128) {
      return 'Password must not exceed 128 characters.';
    }
    final status = PasswordRuleStatus.evaluate(password);
    if (!status.hasUppercase) {
      return 'Add at least one uppercase letter (A-Z).';
    }
    if (!status.hasLowercase) {
      return 'Add at least one lowercase letter (a-z).';
    }
    if (!status.hasDigit) {
      return 'Add at least one number (0-9).';
    }
    if (!status.hasSpecial) {
      return 'Add at least one special character (e.g. !@#\$%).';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if ((value ?? '').isEmpty) {
      return 'Password is required.';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? password,
    String? confirmPassword,
  ) {
    if ((confirmPassword ?? '').isEmpty) {
      return 'Please confirm your password.';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match.';
    }
    return null;
  }

  static String? validateVerificationCode(String? value) {
    final code = (value ?? '').trim();
    if (code.isEmpty) {
      return 'Verification code is required.';
    }
    if (code.length < 4) {
      return 'Enter the full verification code.';
    }
    return null;
  }
}

/// Converts backend, auth, and network errors into clear user-facing messages.
String formatAuthError(Object error) {
  if (error is AccountException) {
    return error.message;
  }
  if (error is EmailAccountLoginException) {
    switch (error.reason) {
      case EmailAccountLoginExceptionReason.invalidCredentials:
        return 'Invalid email or password.';
      case EmailAccountLoginExceptionReason.tooManyAttempts:
        return 'Too many failed attempts. Please wait a few minutes and try again.';
      case EmailAccountLoginExceptionReason.unknown:
        return 'Invalid email or password.';
    }
  }
  if (error is EmailAccountRequestException) {
    switch (error.reason) {
      case EmailAccountRequestExceptionReason.expired:
        return 'That code has expired. Please request a new one.';
      case EmailAccountRequestExceptionReason.invalid:
        return 'Invalid verification code. Please check and try again.';
      case EmailAccountRequestExceptionReason.policyViolation:
        return 'The password does not meet security requirements.';
      case EmailAccountRequestExceptionReason.tooManyAttempts:
        return 'Too many attempts. Please wait a few minutes and try again.';
      case EmailAccountRequestExceptionReason.unknown:
        return 'Request could not be completed. Please try again.';
    }
  }
  if (error is AuthUserBlockedException) {
    return 'This account has been suspended. Please contact support.';
  }
  if (error is SocketException) {
    return 'Cannot reach the Smart Pooling server. Check your connection and try again.';
  }
  if (error is TimeoutException) {
    return 'The request timed out. Please try again.';
  }
  if (error is ServerpodClientNetworkException) {
    return 'Cannot connect to the server. Make sure the backend is running.';
  }
  if (error is ServerpodClientUnauthorized ||
      error is ServerpodClientForbidden) {
    return 'Your session has expired. Please sign in again.';
  }
  if (error is ServerpodClientHttpException) {
    if (error.statusCode >= 500) {
      return 'Server error (${error.statusCode}). Please try again shortly.';
    }
    if (error.message.trim().isNotEmpty) {
      return error.message;
    }
  }
  if (error is ServerpodClientException && error.message.trim().isNotEmpty) {
    return error.message;
  }

  final message = error.toString();
  if (message.contains('Failed host lookup') ||
      message.contains('Connection refused') ||
      message.contains('Network is unreachable')) {
    return 'Cannot connect to the server. Check your network and try again.';
  }
  return 'Something went wrong. Please try again.';
}
