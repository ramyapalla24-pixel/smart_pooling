import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'account_validator.dart';

/// Authenticated profile endpoints for Smart Pooling.
///
/// Requires a valid authenticated session for every method.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the currently authenticated user's profile.
  ///
  /// If the user signed up through the passwordless Email OTP flow and does
  /// not yet have a [UserAccountProfile] row, one is created from their auth
  /// user profile metadata.
  Future<UserAccountProfile> me(Session session) async {
    final authUserId = session.authenticated!.authUserId;

    final existing = await UserAccountProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    final userProfile = await session.authenticated!.userProfile(session);
    final email = (userProfile?.email ?? '').trim().toLowerCase();
    final fullName = (userProfile?.fullName ?? '').trim();
    final now = DateTime.now().toUtc();

    final created = await UserAccountProfile.db.insertRow(
      session,
      UserAccountProfile(
        authUserId: authUserId,
        fullName: fullName.isNotEmpty
            ? fullName
            : (email.contains('@') ? email.split('@').first : 'Smart Pooler'),
        email: email,
        phone: '',
        createdAt: now,
        updatedAt: now,
      ),
    );

    return created;
  }

  /// Updates the authenticated user's full name, phone number, role, and optional photo URL.
  Future<UserAccountProfile> updateProfile(
    Session session, {
    required String fullName,
    required String phone,
    UserRole? role,
    String? photoUrl,
  }) async {
    AccountValidator.validateFullName(fullName);
    AccountValidator.validatePhone(phone);

    final normalizedName = AccountValidator.normalizeFullName(fullName);
    final normalizedPhone = AccountValidator.normalizePhone(phone);
    final profile = await me(session);

    profile.fullName = normalizedName;
    profile.phone = normalizedPhone;
    if (role != null) profile.role = role;
    if (photoUrl != null) {
      final trimmed = photoUrl.trim();
      profile.photoUrl = trimmed.isEmpty ? null : trimmed;
    }
    profile.updatedAt = DateTime.now().toUtc();

    return UserAccountProfile.db.updateRow(session, profile);
  }
}
