/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:smart_pooling_client/src/protocol/account/user_account_profile.dart'
    as _i4hfqmox;
import 'package:smart_pooling_client/src/protocol/account/user_role.dart'
    as _i9drek6s;
import 'package:smart_pooling_client/src/protocol/greetings/greeting.dart'
    as _i4lmyb3q;
import 'package:smart_pooling_client/src/protocol/rides/app_notification.dart'
    as _idulg4ef;
import 'package:smart_pooling_client/src/protocol/rides/dashboard_summary.dart'
    as _im3k7aqi;
import 'package:smart_pooling_client/src/protocol/rides/ride.dart' as _i9hyatza;
import 'package:smart_pooling_client/src/protocol/rides/ride_status.dart'
    as _i0wjbv5s;
import 'package:smart_pooling_client/src/protocol/rides/ride_vehicle_type.dart'
    as _i13wxx31;
import 'package:smart_pooling_client/src/protocol/trackshowx/backup_match.dart'
    as _i6obf6xu;
import 'package:smart_pooling_client/src/protocol/trackshowx/backup_matching_overview.dart'
    as _imjkplim;
import 'package:smart_pooling_client/src/protocol/trackshowx/group_fallback_ride.dart'
    as _icec0zfp;
import 'package:smart_pooling_client/src/protocol/trackshowx/jury_demo_state.dart'
    as _i6e5rvm9;
import 'package:smart_pooling_client/src/protocol/trackshowx/profile_overview.dart'
    as _iw8rbvr7;
import 'package:smart_pooling_client/src/protocol/trackshowx/rewards_overview.dart'
    as _iycoqyur;
import 'package:smart_pooling_client/src/protocol/trackshowx/ride_booking.dart'
    as _iq8trse2;
import 'package:smart_pooling_client/src/protocol/trackshowx/ride_join_request.dart'
    as _i1yr1pam;
import 'protocol.dart' as _il2as5qe;

/// Public account authentication endpoints for Smart Pooling.
///
/// Uses Serverpod's built-in email identity provider for Argon2id password
/// hashing (peppered with `emailSecretHashPepper`), rate limiting, and JWT
/// session issuance. Plain-text passwords are never stored.
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// Registers a new Smart Pooling account with full profile details and
  /// returns an authenticated session token.
  ///
  /// Throws [AccountException] with:
  /// - [AccountErrorCode.validationError] if any field is invalid.
  /// - [AccountErrorCode.emailAlreadyExists] if the email is already registered.
  _ida.Future<_iacc.AuthSuccess> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    required _i9drek6s.UserRole role,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'account',
    'register',
    {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'confirmPassword': confirmPassword,
      'role': role,
    },
  );

  /// Signs in an existing user using email and password and returns a new JWT
  /// authentication session.
  ///
  /// Throws [AccountException] with:
  /// - [AccountErrorCode.validationError] if email/password format is empty/invalid.
  /// - [AccountErrorCode.invalidCredentials] if credentials do not match.
  /// - [AccountErrorCode.tooManyAttempts] if failed-login rate limit is hit.
  _ida.Future<_iacc.AuthSuccess> loginWithPassword({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'account',
    'loginWithPassword',
    {
      'email': email,
      'password': password,
    },
  );
}

/// Authenticated profile endpoints for Smart Pooling.
///
/// Requires a valid authenticated session for every method.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the currently authenticated user's profile.
  ///
  /// If the user signed up through the passwordless Email OTP flow and does
  /// not yet have a [UserAccountProfile] row, one is created from their auth
  /// user profile metadata.
  _ida.Future<_i4hfqmox.UserAccountProfile> me() =>
      caller.callServerEndpoint<_i4hfqmox.UserAccountProfile>(
        'profile',
        'me',
        {},
      );

  /// Updates the authenticated user's full name, phone number, role, and optional photo URL.
  _ida.Future<_i4hfqmox.UserAccountProfile> updateProfile({
    required String fullName,
    required String phone,
    _i9drek6s.UserRole? role,
    String? photoUrl,
  }) => caller.callServerEndpoint<_i4hfqmox.UserAccountProfile>(
    'profile',
    'updateProfile',
    {
      'fullName': fullName,
      'phone': phone,
      'role': role,
      'photoUrl': photoUrl,
    },
  );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i4lmyb3q.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i4lmyb3q.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Authenticated dashboard, notification, emergency SOS, and optional demo
/// data endpoints for Smart Pooling.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Returns the live dashboard summary for the signed-in user.
  _ida.Future<_im3k7aqi.DashboardSummary> getSummary() =>
      caller.callServerEndpoint<_im3k7aqi.DashboardSummary>(
        'dashboard',
        'getSummary',
        {},
      );

  /// Returns notifications for the authenticated user, newest first.
  _ida.Future<List<_idulg4ef.AppNotification>> getNotifications() =>
      caller.callServerEndpoint<List<_idulg4ef.AppNotification>>(
        'dashboard',
        'getNotifications',
        {},
      );

  /// Marks a single notification owned by the user as read.
  _ida.Future<void> markNotificationRead(int notificationId) =>
      caller.callServerEndpoint<void>(
        'dashboard',
        'markNotificationRead',
        {'notificationId': notificationId},
      );

  /// Marks all unread notifications for the authenticated user as read.
  _ida.Future<void> markAllNotificationsRead() =>
      caller.callServerEndpoint<void>(
        'dashboard',
        'markAllNotificationsRead',
        {},
      );

  /// Logs an Emergency / SOS safety alert notification for the user.
  _ida.Future<_idulg4ef.AppNotification> triggerEmergencyAlert({
    String? message,
    String? location,
  }) => caller.callServerEndpoint<_idulg4ef.AppNotification>(
    'dashboard',
    'triggerEmergencyAlert',
    {
      'message': message,
      'location': location,
    },
  );

  /// Inserts clearly labeled sample/demo rides and notifications for the
  /// authenticated user so the full dashboard can be explored right away.
  _ida.Future<_im3k7aqi.DashboardSummary> loadDemoData() =>
      caller.callServerEndpoint<_im3k7aqi.DashboardSummary>(
        'dashboard',
        'loadDemoData',
        {},
      );

  /// Removes all sample/demo rides and notifications for the signed-in user.
  _ida.Future<_im3k7aqi.DashboardSummary> clearDemoData() =>
      caller.callServerEndpoint<_im3k7aqi.DashboardSummary>(
        'dashboard',
        'clearDemoData',
        {},
      );
}

/// Authenticated ride management endpoints for Smart Pooling.
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  /// Returns all rides owned by the signed-in user, newest first.
  _ida.Future<List<_i9hyatza.Ride>> listMyRides() =>
      caller.callServerEndpoint<List<_i9hyatza.Ride>>(
        'ride',
        'listMyRides',
        {},
      );

  /// Searches upcoming rides that can be joined.
  ///
  /// Returns real offered rides from other users matching [query] and
  /// [vehicleType].
  _ida.Future<List<_i9hyatza.Ride>> findRides({
    String? query,
    _i13wxx31.RideVehicleType? vehicleType,
  }) => caller.callServerEndpoint<List<_i9hyatza.Ride>>(
    'ride',
    'findRides',
    {
      'query': query,
      'vehicleType': vehicleType,
    },
  );

  /// Creates a new offered ride (driver role) owned by the authenticated user.
  _ida.Future<_i9hyatza.Ride> offerRide({
    required _i13wxx31.RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required int seatsAvailable,
    String? vehicleDetails,
    double? estimatedFare,
    String? notes,
  }) => caller.callServerEndpoint<_i9hyatza.Ride>(
    'ride',
    'offerRide',
    {
      'vehicleType': vehicleType,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt,
      'seatsAvailable': seatsAvailable,
      'vehicleDetails': vehicleDetails,
      'estimatedFare': estimatedFare,
      'notes': notes,
    },
  );

  /// Creates a ride request (rider role) owned by the authenticated user.
  _ida.Future<_i9hyatza.Ride> requestRide({
    required _i13wxx31.RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    double? estimatedFare,
    String? notes,
  }) => caller.callServerEndpoint<_i9hyatza.Ride>(
    'ride',
    'requestRide',
    {
      'vehicleType': vehicleType,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt,
      'partnerName': partnerName,
      'partnerPhone': partnerPhone,
      'estimatedFare': estimatedFare,
      'notes': notes,
    },
  );

  /// Books a seat on another user's offered ride inside a transaction.
  _ida.Future<_i9hyatza.Ride> joinRide(int offeredRideId) =>
      caller.callServerEndpoint<_i9hyatza.Ride>(
        'ride',
        'joinRide',
        {'offeredRideId': offeredRideId},
      );

  /// Updates the status of a ride owned by the signed-in user.
  _ida.Future<_i9hyatza.Ride> updateRideStatus({
    required int rideId,
    required _i0wjbv5s.RideStatus status,
  }) => caller.callServerEndpoint<_i9hyatza.Ride>(
    'ride',
    'updateRideStatus',
    {
      'rideId': rideId,
      'status': status,
    },
  );

  /// Deletes a ride owned by the signed-in user.
  _ida.Future<void> deleteRide(int rideId) => caller.callServerEndpoint<void>(
    'ride',
    'deleteRide',
    {'rideId': rideId},
  );
}

/// Core TrackShowX endpoint powering:
/// - Join requests & accept/reject workflow (no duplicates, no overbooking)
/// - Confirmed bookings & cancellations with reliability scoring
/// - Smart Backup Driver Matching (route, timing, seats, reliability)
/// - Group Fallback matching respecting vehicle capacity
/// - Rewards & achievement badges (duplicate-safe)
/// - Controlled Hackathon Jury Demonstration scenarios
/// {@category Endpoint}
class EndpointTrackshowx extends _isc.EndpointRef {
  EndpointTrackshowx(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trackshowx';

  /// Sends a join request for an offered [rideId], preventing duplicates and
  /// overbooking.
  _ida.Future<_i1yr1pam.RideJoinRequest> sendJoinRequest({
    required int rideId,
    required int seatsRequested,
    String? message,
  }) => caller.callServerEndpoint<_i1yr1pam.RideJoinRequest>(
    'trackshowx',
    'sendJoinRequest',
    {
      'rideId': rideId,
      'seatsRequested': seatsRequested,
      'message': message,
    },
  );

  /// Lists join requests sent to rides owned by the signed-in driver.
  _ida.Future<List<_i1yr1pam.RideJoinRequest>> listIncomingRequests() =>
      caller.callServerEndpoint<List<_i1yr1pam.RideJoinRequest>>(
        'trackshowx',
        'listIncomingRequests',
        {},
      );

  /// Lists join requests created by the signed-in passenger.
  _ida.Future<List<_i1yr1pam.RideJoinRequest>> listMyJoinRequests() =>
      caller.callServerEndpoint<List<_i1yr1pam.RideJoinRequest>>(
        'trackshowx',
        'listMyJoinRequests',
        {},
      );

  /// Allows a driver to accept or reject a passenger's join request.
  /// Accepting runs inside a locked transaction to guarantee zero overbooking.
  _ida.Future<_i1yr1pam.RideJoinRequest> respondToJoinRequest({
    required int requestId,
    required bool accept,
  }) => caller.callServerEndpoint<_i1yr1pam.RideJoinRequest>(
    'trackshowx',
    'respondToJoinRequest',
    {
      'requestId': requestId,
      'accept': accept,
    },
  );

  /// Lists all bookings involving the signed-in user (as passenger or driver).
  _ida.Future<List<_iq8trse2.RideBooking>> listMyBookings() =>
      caller.callServerEndpoint<List<_iq8trse2.RideBooking>>(
        'trackshowx',
        'listMyBookings',
        {},
      );

  /// Cancels an eligible ride owned by the user, applies deterministic
  /// reliability penalties, records the cancellation, notifies affected
  /// passengers, and triggers Smart Backup Matching when a driver cancels.
  _ida.Future<_imjkplim.BackupMatchingOverview> cancelRideWithBackup({
    required int rideId,
    required String reason,
  }) => caller.callServerEndpoint<_imjkplim.BackupMatchingOverview>(
    'trackshowx',
    'cancelRideWithBackup',
    {
      'rideId': rideId,
      'reason': reason,
    },
  );

  /// Marks a ride completed and optionally awards verified on-time attendance.
  _ida.Future<_i4hfqmox.UserAccountProfile> completeRideWithAttendance({
    required int rideId,
    required bool verifiedOnTime,
  }) => caller.callServerEndpoint<_i4hfqmox.UserAccountProfile>(
    'trackshowx',
    'completeRideWithAttendance',
    {
      'rideId': rideId,
      'verifiedOnTime': verifiedOnTime,
    },
  );

  /// Records a no-show incident, applying a larger penalty for repeated no-shows.
  _ida.Future<_i4hfqmox.UserAccountProfile> recordNoShow({
    required int rideId,
    String? notes,
  }) => caller.callServerEndpoint<_i4hfqmox.UserAccountProfile>(
    'trackshowx',
    'recordNoShow',
    {
      'rideId': rideId,
      'notes': notes,
    },
  );

  /// Returns current Smart Backup Matching status, ranked individual driver
  /// suggestions, and Group Fallback proposals.
  _ida.Future<_imjkplim.BackupMatchingOverview> getBackupMatchingOverview({
    int? originalRideId,
  }) => caller.callServerEndpoint<_imjkplim.BackupMatchingOverview>(
    'trackshowx',
    'getBackupMatchingOverview',
    {'originalRideId': originalRideId},
  );

  /// Explicitly triggers Smart Backup Matching for a cancelled ride ID.
  _ida.Future<_imjkplim.BackupMatchingOverview> triggerBackupMatching({
    required int originalRideId,
  }) => caller.callServerEndpoint<_imjkplim.BackupMatchingOverview>(
    'trackshowx',
    'triggerBackupMatching',
    {'originalRideId': originalRideId},
  );

  /// Accepts a ranked backup driver suggestion after verifying live seat
  /// availability and creating a confirmed replacement ride.
  _ida.Future<_i9hyatza.Ride> acceptBackupMatch({required int matchId}) =>
      caller.callServerEndpoint<_i9hyatza.Ride>(
        'trackshowx',
        'acceptBackupMatch',
        {'matchId': matchId},
      );

  /// Rejects a backup driver suggestion.
  _ida.Future<_i6obf6xu.BackupMatch> rejectBackupMatch({
    required int matchId,
  }) => caller.callServerEndpoint<_i6obf6xu.BackupMatch>(
    'trackshowx',
    'rejectBackupMatch',
    {'matchId': matchId},
  );

  /// Accepts a Group Fallback proposal and creates a confirmed group ride.
  _ida.Future<_i9hyatza.Ride> acceptGroupFallback({required int fallbackId}) =>
      caller.callServerEndpoint<_i9hyatza.Ride>(
        'trackshowx',
        'acceptGroupFallback',
        {'fallbackId': fallbackId},
      );

  /// Declines a Group Fallback proposal.
  _ida.Future<_icec0zfp.GroupFallbackRide> rejectGroupFallback({
    required int fallbackId,
  }) => caller.callServerEndpoint<_icec0zfp.GroupFallbackRide>(
    'trackshowx',
    'rejectGroupFallback',
    {'fallbackId': fallbackId},
  );

  /// Returns live Rewards, Points, Milestones, and earned badges.
  _ida.Future<_iycoqyur.RewardsOverview> getRewardsOverview() =>
      caller.callServerEndpoint<_iycoqyur.RewardsOverview>(
        'trackshowx',
        'getRewardsOverview',
        {},
      );

  /// Returns full Profile details plus reliability history and stats.
  _ida.Future<_iw8rbvr7.ProfileOverview> getProfileOverview() =>
      caller.callServerEndpoint<_iw8rbvr7.ProfileOverview>(
        'trackshowx',
        'getProfileOverview',
        {},
      );

  /// Sets up the complete hackathon jury demo scenario:
  /// 1. Confirmed ride booked on a driver who cancels
  /// 2. Cancellation record + reliability score event + notifications
  /// 3. 3 ranked alternative backup drivers (by route, timing, seats, reliability)
  /// 4. Optional Group Fallback proposal if [groupFallbackOnly] is true
  _ida.Future<_i6e5rvm9.JuryDemoState> loadJuryDemoScenario({
    required bool groupFallbackOnly,
  }) => caller.callServerEndpoint<_i6e5rvm9.JuryDemoState>(
    'trackshowx',
    'loadJuryDemoScenario',
    {'groupFallbackOnly': groupFallbackOnly},
  );

  /// Clears all TrackShowX demo rows created by Jury Demo Mode or Load Demo.
  _ida.Future<_i6e5rvm9.JuryDemoState> clearJuryDemo() =>
      caller.callServerEndpoint<_i6e5rvm9.JuryDemoState>(
        'trackshowx',
        'clearJuryDemo',
        {},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAccount account = EndpointAccount(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointTrackshowx trackshowx = EndpointTrackshowx(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'account': account,
    'profile': profile,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'dashboard': dashboard,
    'ride': ride,
    'trackshowx': trackshowx,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
