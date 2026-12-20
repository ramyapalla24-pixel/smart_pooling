import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:smart_pooling_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Account and Profile endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    final session = sessionBuilder.build();

    test(
      'when registering a valid user then creates hashed credential, profile, and returns session',
      () async {
        const rawPassword = 'PoolUser@2026';
        final auth = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Aarav Mehta',
          email: 'Aarav.Mehta@Example.com',
          phone: '+91 98765 43210',
          password: rawPassword,
          confirmPassword: rawPassword,
        );

        expect(auth.token, isNotEmpty);

        final profile = await UserAccountProfile.db.findFirstRow(
          session,
          where: (t) => t.email.equals('aarav.mehta@example.com'),
        );
        expect(profile, isNotNull);
        expect(profile!.fullName, 'Aarav Mehta');
        expect(profile.phone, '+919876543210');

        final emailAccount = await EmailAccount.db.findFirstRow(
          session,
          where: (t) => t.email.equals('aarav.mehta@example.com'),
        );
        expect(emailAccount, isNotNull);
        expect(emailAccount!.passwordHash, isNotEmpty);
        expect(emailAccount.passwordHash, isNot(equals(rawPassword)));
        expect(emailAccount.passwordHash.contains(rawPassword), isFalse);
      },
    );

    test(
      'when registering a duplicate email (case-insensitive) then throws emailAlreadyExists',
      () async {
        await endpoints.account.register(
          sessionBuilder,
          fullName: 'First User',
          email: 'dup@example.com',
          phone: '9876543210',
          password: 'Password@123',
          confirmPassword: 'Password@123',
        );

        await expectLater(
          endpoints.account.register(
            sessionBuilder,
            fullName: 'Second User',
            email: 'DUP@Example.com',
            phone: '9876543211',
            password: 'Password@123',
            confirmPassword: 'Password@123',
          ),
          throwsA(
            isA<AccountException>().having(
              (e) => e.code,
              'code',
              AccountErrorCode.emailAlreadyExists,
            ),
          ),
        );
      },
    );

    test(
      'when registering with mismatched confirmPassword then throws validationError',
      () async {
        await expectLater(
          endpoints.account.register(
            sessionBuilder,
            fullName: 'Test User',
            email: 'mismatch@example.com',
            phone: '9876543210',
            password: 'Password@123',
            confirmPassword: 'Password@456',
          ),
          throwsA(
            isA<AccountException>().having(
              (e) => e.field,
              'field',
              'confirmPassword',
            ),
          ),
        );
      },
    );

    test(
      'when logging in with valid credentials then succeeds and wrong password throws invalidCredentials',
      () async {
        await endpoints.account.register(
          sessionBuilder,
          fullName: 'Priya Nair',
          email: 'priya@example.com',
          phone: '9876501234',
          password: 'LoginPass@2026',
          confirmPassword: 'LoginPass@2026',
        );

        final loginAuth = await endpoints.account.loginWithPassword(
          sessionBuilder,
          email: 'PRIYA@example.com',
          password: 'LoginPass@2026',
        );
        expect(loginAuth.token, isNotEmpty);

        await expectLater(
          endpoints.account.loginWithPassword(
            sessionBuilder,
            email: 'priya@example.com',
            password: 'WrongPassword@2026',
          ),
          throwsA(
            isA<AccountException>().having(
              (e) => e.code,
              'code',
              AccountErrorCode.invalidCredentials,
            ),
          ),
        );
      },
    );

    test(
      'when calling protected profile.me without authentication then throws unauthenticated',
      () async {
        final unauthed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.profile.me(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when calling profile.me and updateProfile while authenticated then returns and updates user details',
      () async {
        final auth = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Rohan Kulkarni',
          email: 'rohan@example.com',
          phone: '9876543210',
          password: 'StrongPass@99',
          confirmPassword: 'StrongPass@99',
        );

        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            auth.authUserId.toString(),
            {},
          ),
        );

        final me = await endpoints.profile.me(authed);
        expect(me.fullName, 'Rohan Kulkarni');
        expect(me.email, 'rohan@example.com');
        expect(me.phone, '9876543210');

        final updated = await endpoints.profile.updateProfile(
          authed,
          fullName: 'Rohan S. Kulkarni',
          phone: '+91 99887 76655',
        );
        expect(updated.fullName, 'Rohan S. Kulkarni');
        expect(updated.phone, '+919988776655');
      },
    );
  });
}
