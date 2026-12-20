import 'package:smart_pooling_server/src/account/account_validator.dart';
import 'package:smart_pooling_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  group('Given AccountValidator', () {
    group('when validating fullName', () {
      test('then normalizes whitespace and accepts valid names', () {
        expect(
          AccountValidator.normalizeFullName('  Jane   Doe  '),
          'Jane Doe',
        );
        expect(
          () => AccountValidator.validateFullName("O'Connor-Smith Jr."),
          returnsNormally,
        );
      });

      test('then rejects empty, short, and numeric names', () {
        for (final bad in ['', '   ', 'A', 'John123']) {
          expect(
            () => AccountValidator.validateFullName(bad),
            throwsA(
              isA<AccountException>().having(
                (e) => e.field,
                'field',
                'fullName',
              ),
            ),
          );
        }
      });
    });

    group('when validating email', () {
      test('then lowercases and accepts valid emails', () {
        expect(
          AccountValidator.normalizeEmail('  User@Example.COM  '),
          'user@example.com',
        );
        expect(
          () => AccountValidator.validateEmail('rider.one+test@domain.co.in'),
          returnsNormally,
        );
      });

      test('then rejects empty and malformed emails', () {
        for (final bad in ['', 'not-an-email', 'a@b', 'a@b.c', 'a b@c.com']) {
          expect(
            () => AccountValidator.validateEmail(bad),
            throwsA(
              isA<AccountException>().having(
                (e) => e.field,
                'field',
                'email',
              ),
            ),
          );
        }
      });
    });

    group('when validating phone', () {
      test('then normalizes formatting and accepts valid numbers', () {
        expect(
          AccountValidator.normalizePhone('+91 98765-43210'),
          '+919876543210',
        );
        expect(
          () => AccountValidator.validatePhone('9876543210'),
          returnsNormally,
        );
        expect(
          () => AccountValidator.validatePhone('+1 (415) 555-0199'),
          returnsNormally,
        );
      });

      test('then rejects empty, too short, too long, and alpha phones', () {
        for (final bad in ['', '12345', '1234567890123456', '+91abc1234567']) {
          expect(
            () => AccountValidator.validatePhone(bad),
            throwsA(
              isA<AccountException>().having(
                (e) => e.field,
                'field',
                'phone',
              ),
            ),
          );
        }
      });
    });

    group('when validating password', () {
      test('then accepts strong passwords', () {
        expect(
          () => AccountValidator.validatePassword('PoolRide@2026'),
          returnsNormally,
        );
      });

      test('then rejects weak passwords', () {
        for (final bad in [
          '',
          'Ab1!',
          'alllowercase1!',
          'ALLUPPERCASE1!',
          'NoDigitsHere!',
          'NoSpecial123',
        ]) {
          expect(
            () => AccountValidator.validatePassword(bad),
            throwsA(
              isA<AccountException>().having(
                (e) => e.field,
                'field',
                'password',
              ),
            ),
          );
        }
      });
    });

    group('when validating confirmPassword', () {
      test('then accepts matching passwords and rejects mismatches', () {
        expect(
          () => AccountValidator.validateConfirmPassword(
            'PoolRide@2026',
            'PoolRide@2026',
          ),
          returnsNormally,
        );
        expect(
          () => AccountValidator.validateConfirmPassword('PoolRide@2026', ''),
          throwsA(
            isA<AccountException>().having(
              (e) => e.field,
              'field',
              'confirmPassword',
            ),
          ),
        );
        expect(
          () => AccountValidator.validateConfirmPassword(
            'PoolRide@2026',
            'Different@2026',
          ),
          throwsA(
            isA<AccountException>().having(
              (e) => e.field,
              'field',
              'confirmPassword',
            ),
          ),
        );
      });
    });
  });
}
