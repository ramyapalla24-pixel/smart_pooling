import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pooling/utils/auth_validators.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

void main() {
  group('AuthValidators', () {
    test('validates full names', () {
      expect(AuthValidators.validateFullName(''), isNotNull);
      expect(AuthValidators.validateFullName('A'), isNotNull);
      expect(AuthValidators.validateFullName('User123'), isNotNull);
      expect(AuthValidators.validateFullName('Ananya Rao'), isNull);
      expect(AuthValidators.validateFullName("D'Souza-Kumar"), isNull);
    });

    test('validates email addresses', () {
      expect(AuthValidators.validateEmail(''), isNotNull);
      expect(AuthValidators.validateEmail('invalid'), isNotNull);
      expect(AuthValidators.validateEmail('a@b'), isNotNull);
      expect(AuthValidators.validateEmail('ananya@smartpooling.com'), isNull);
    });

    test('validates phone numbers', () {
      expect(AuthValidators.validatePhone(''), isNotNull);
      expect(AuthValidators.validatePhone('12345'), isNotNull);
      expect(AuthValidators.validatePhone('abc9876543210'), isNotNull);
      expect(AuthValidators.validatePhone('9876543210'), isNull);
      expect(AuthValidators.validatePhone('+91 98765-43210'), isNull);
    });

    test('validates password strength and rules', () {
      expect(AuthValidators.validatePassword(''), isNotNull);
      expect(AuthValidators.validatePassword('weak'), isNotNull);
      expect(AuthValidators.validatePassword('lowercase1!'), isNotNull);
      expect(AuthValidators.validatePassword('UPPERCASE1!'), isNotNull);
      expect(AuthValidators.validatePassword('NoNumbers!'), isNotNull);
      expect(AuthValidators.validatePassword('NoSpecial123'), isNotNull);
      expect(AuthValidators.validatePassword('Strong@2026'), isNull);

      final status = PasswordRuleStatus.evaluate('Strong@2026');
      expect(status.isValid, isTrue);
    });

    test('validates confirm password matches', () {
      expect(
        AuthValidators.validateConfirmPassword('Strong@2026', ''),
        isNotNull,
      );
      expect(
        AuthValidators.validateConfirmPassword('Strong@2026', 'Other@2026'),
        isNotNull,
      );
      expect(
        AuthValidators.validateConfirmPassword('Strong@2026', 'Strong@2026'),
        isNull,
      );
    });
  });

  group('formatAuthError', () {
    test('returns AccountException message directly', () {
      final err = AccountException(
        code: AccountErrorCode.emailAlreadyExists,
        message: 'An account with this email already exists.',
        field: 'email',
      );
      expect(formatAuthError(err), err.message);
    });

    test('maps network and timeout errors to friendly messages', () {
      expect(
        formatAuthError(const SocketException('refused')),
        contains('Cannot reach the Smart Pooling server'),
      );
      expect(
        formatAuthError(TimeoutException('timeout')),
        contains('timed out'),
      );
    });
  });
}
