import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'account_validator.dart';

/// Public account authentication endpoints for Smart Pooling.
///
/// Uses Serverpod's built-in email identity provider for Argon2id password
/// hashing (peppered with `emailSecretHashPepper`), rate limiting, and JWT
/// session issuance. Plain-text passwords are never stored.
class AccountEndpoint extends Endpoint {
  /// Registers a new Smart Pooling account with full profile details and
  /// returns an authenticated session token.
  ///
  /// Throws [AccountException] with:
  /// - [AccountErrorCode.validationError] if any field is invalid.
  /// - [AccountErrorCode.emailAlreadyExists] if the email is already registered.
  Future<AuthSuccess> register(
    Session session, {
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    UserRole role = UserRole.passenger,
  }) async {
    AccountValidator.validateFullName(fullName);
    AccountValidator.validateEmail(email);
    AccountValidator.validatePhone(phone);
    AccountValidator.validatePassword(password);
    AccountValidator.validateConfirmPassword(password, confirmPassword);

    final normalizedName = AccountValidator.normalizeFullName(fullName);
    final normalizedEmail = AccountValidator.normalizeEmail(email);
    final normalizedPhone = AccountValidator.normalizePhone(phone);

    // Prevent duplicate accounts across both Serverpod auth and our profile table.
    final existingAuthAccount = await AuthServices.instance.emailIdp.admin
        .findAccount(session, email: normalizedEmail);
    if (existingAuthAccount != null) {
      throw AccountException(
        code: AccountErrorCode.emailAlreadyExists,
        field: 'email',
        message: 'An account with this email already exists.',
      );
    }

    final existingProfile = await UserAccountProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );
    if (existingProfile != null) {
      throw AccountException(
        code: AccountErrorCode.emailAlreadyExists,
        field: 'email',
        message: 'An account with this email already exists.',
      );
    }

    try {
      return await session.db.transaction((transaction) async {
        final authUser = await AuthServices.instance.authUsers.create(
          session,
          transaction: transaction,
        );

        await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
          session,
          authUserId: authUser.id,
          email: normalizedEmail,
          password: password,
          transaction: transaction,
        );

        await AuthServices.instance.userProfiles.createUserProfile(
          session,
          authUser.id,
          UserProfileData(
            fullName: normalizedName,
            email: normalizedEmail,
          ),
          transaction: transaction,
        );

        final now = DateTime.now().toUtc();
        await UserAccountProfile.db.insertRow(
          session,
          UserAccountProfile(
            authUserId: authUser.id,
            fullName: normalizedName,
            email: normalizedEmail,
            phone: normalizedPhone,
            role: role,
            reliabilityScore: 100,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );

        return AuthServices.instance.tokenManager.issueToken(
          session,
          authUserId: authUser.id,
          method: AuthServices.instance.emailIdp.method,
          transaction: transaction,
        );
      });
    } on AccountException {
      rethrow;
    } on DatabaseQueryException catch (e) {
      if (e.code == '23505') {
        throw AccountException(
          code: AccountErrorCode.emailAlreadyExists,
          field: 'email',
          message: 'An account with this email already exists.',
        );
      }
      session.log(
        'Database error during registration: $e',
        level: LogLevel.error,
      );
      throw AccountException(
        code: AccountErrorCode.serverError,
        message: 'Unable to create your account right now. Please try again.',
      );
    } catch (e, stackTrace) {
      session.log(
        'Unexpected error during registration: $e',
        level: LogLevel.error,
        stackTrace: stackTrace,
      );
      throw AccountException(
        code: AccountErrorCode.serverError,
        message: 'Unable to create your account right now. Please try again.',
      );
    }
  }

  /// Signs in an existing user using email and password and returns a new JWT
  /// authentication session.
  ///
  /// Throws [AccountException] with:
  /// - [AccountErrorCode.validationError] if email/password format is empty/invalid.
  /// - [AccountErrorCode.invalidCredentials] if credentials do not match.
  /// - [AccountErrorCode.tooManyAttempts] if failed-login rate limit is hit.
  Future<AuthSuccess> loginWithPassword(
    Session session, {
    required String email,
    required String password,
  }) async {
    AccountValidator.validateEmail(email);
    if (password.isEmpty) {
      throw AccountException(
        code: AccountErrorCode.validationError,
        field: 'password',
        message: 'Password is required.',
      );
    }

    final normalizedEmail = AccountValidator.normalizeEmail(email);

    try {
      return await AuthServices.instance.emailIdp.login(
        session,
        email: normalizedEmail,
        password: password,
      );
    } on EmailAccountLoginException catch (e) {
      switch (e.reason) {
        case EmailAccountLoginExceptionReason.tooManyAttempts:
          throw AccountException(
            code: AccountErrorCode.tooManyAttempts,
            message:
                'Too many failed login attempts. Please wait a few minutes and try again.',
          );
        case EmailAccountLoginExceptionReason.invalidCredentials:
          throw AccountException(
            code: AccountErrorCode.invalidCredentials,
            message: 'Invalid email or password.',
          );
        case EmailAccountLoginExceptionReason.unknown:
          throw AccountException(
            code: AccountErrorCode.invalidCredentials,
            message: 'Invalid email or password.',
          );
      }
    } on AuthUserBlockedException {
      throw AccountException(
        code: AccountErrorCode.invalidCredentials,
        message: 'This account has been suspended. Please contact support.',
      );
    } on AccountException {
      rethrow;
    } catch (e, stackTrace) {
      session.log(
        'Unexpected error during login: $e',
        level: LogLevel.error,
        stackTrace: stackTrace,
      );
      throw AccountException(
        code: AccountErrorCode.serverError,
        message: 'Unable to sign in right now. Please try again.',
      );
    }
  }
}
