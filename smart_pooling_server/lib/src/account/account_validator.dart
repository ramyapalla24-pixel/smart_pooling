import '../generated/protocol.dart';

/// Backend validation rules for Smart Pooling registration and login inputs.
///
/// Mirrors the client-side validators so all input constraints are enforced
/// server-side regardless of the caller.
class AccountValidator {
  AccountValidator._();

  static final RegExp _namePattern = RegExp(r"^[a-zA-Z][a-zA-Z\s.'-]{1,79}$");
  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _phoneAllowedChars = RegExp(r'^\+?[\d\s\-()]+$');
  static final RegExp _hasUppercase = RegExp(r'[A-Z]');
  static final RegExp _hasLowercase = RegExp(r'[a-z]');
  static final RegExp _hasDigit = RegExp(r'\d');
  static final RegExp _hasSpecial = RegExp(r'[^a-zA-Z0-9]');

  /// Normalizes a full name by trimming and collapsing repeated whitespace.
  static String normalizeFullName(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Normalizes an email address by trimming and lowercasing.
  static String normalizeEmail(String value) {
    return value.trim().toLowerCase();
  }

  /// Normalizes a phone number by preserving an optional leading `+` and
  /// stripping formatting separators (spaces, dashes, parentheses).
  static String normalizePhone(String value) {
    final trimmed = value.trim();
    final hasPlus = trimmed.startsWith('+');
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    return hasPlus ? '+$digits' : digits;
  }

  static void validateFullName(String fullName) {
    final normalized = normalizeFullName(fullName);
    if (normalized.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'fullName',
        message: 'Full name is required.',
      );
    }
    if (normalized.length < 2 || normalized.length > 80) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'fullName',
        message: 'Full name must be between 2 and 80 characters.',
      );
    }
    if (!_namePattern.hasMatch(normalized)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'fullName',
        message: 'Enter a valid full name using letters and spaces only.',
      );
    }
  }

  static void validateEmail(String email) {
    final normalized = normalizeEmail(email);
    if (normalized.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'email',
        message: 'Email address is required.',
      );
    }
    if (normalized.length > 254 || !_emailPattern.hasMatch(normalized)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'email',
        message: 'Enter a valid email address.',
      );
    }
  }

  static void validatePhone(String phone) {
    final trimmed = phone.trim();
    if (trimmed.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'phone',
        message: 'Phone number is required.',
      );
    }
    if (!_phoneAllowedChars.hasMatch(trimmed)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'phone',
        message: 'Phone number may only contain digits, spaces, +, -, and ().',
      );
    }
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 15) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'phone',
        message: 'Enter a valid phone number with 10 to 15 digits.',
      );
    }
  }

  static void validatePassword(String password) {
    if (password.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password is required.',
      );
    }
    if (password.length < 8) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must be at least 8 characters long.',
      );
    }
    if (password.length > 128) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must not exceed 128 characters.',
      );
    }
    if (!_hasUppercase.hasMatch(password)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must contain at least one uppercase letter.',
      );
    }
    if (!_hasLowercase.hasMatch(password)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must contain at least one lowercase letter.',
      );
    }
    if (!_hasDigit.hasMatch(password)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must contain at least one number.',
      );
    }
    if (!_hasSpecial.hasMatch(password)) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password must contain at least one special character.',
      );
    }
  }

  static void validateConfirmPassword(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'confirmPassword',
        message: 'Please confirm your password.',
      );
    }
    if (password != confirmPassword) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'confirmPassword',
        message: 'Passwords do not match.',
      );
    }
  }
}
