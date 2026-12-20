import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../client.dart';

/// Handles all authentication and profile calls against the Serverpod backend.
class AuthService {
  const AuthService._();

  /// Registers a new user, hashes the password securely on the server, stores
  /// the user profile in the database, and starts an authenticated session.
  static Future<AuthSuccess> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    UserRole role = UserRole.passenger,
  }) async {
    final authSuccess = await client.account.register(
      fullName: fullName.trim(),
      email: email.trim().toLowerCase(),
      phone: phone.trim(),
      password: password,
      confirmPassword: confirmPassword,
      role: role,
    );
    await client.auth.updateSignedInUser(authSuccess);
    return authSuccess;
  }

  /// Signs in with email and password and saves the returned JWT session.
  static Future<AuthSuccess> loginWithPassword({
    required String email,
    required String password,
  }) async {
    final authSuccess = await client.account.loginWithPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
    await client.auth.updateSignedInUser(authSuccess);
    return authSuccess;
  }

  /// Starts a password reset flow by sending a verification code to [email].
  static Future<UuidValue> startPasswordReset({required String email}) {
    return client.emailIdp.startPasswordReset(
      email: email.trim().toLowerCase(),
    );
  }

  /// Verifies the password reset code and returns a completion token.
  static Future<String> verifyPasswordResetCode({
    required UuidValue passwordResetRequestId,
    required String verificationCode,
  }) {
    return client.emailIdp.verifyPasswordResetCode(
      passwordResetRequestId: passwordResetRequestId,
      verificationCode: verificationCode.trim(),
    );
  }

  /// Finishes the password reset flow and revokes existing sessions.
  static Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) {
    return client.emailIdp.finishPasswordReset(
      finishPasswordResetToken: finishPasswordResetToken,
      newPassword: newPassword,
    );
  }

  /// Fetches the authenticated user's profile from the protected endpoint.
  static Future<UserAccountProfile> getMyProfile() {
    return client.profile.me();
  }

  /// Updates the authenticated user's profile details.
  static Future<UserAccountProfile> updateProfile({
    required String fullName,
    required String phone,
    UserRole? role,
    String? photoUrl,
  }) {
    return client.profile.updateProfile(
      fullName: fullName.trim(),
      phone: phone.trim(),
      role: role,
      photoUrl: photoUrl,
    );
  }

  /// Signs out the current device session.
  static Future<void> signOut() {
    return client.auth.signOutDevice();
  }
}
