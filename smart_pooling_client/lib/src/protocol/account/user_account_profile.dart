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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:smart_pooling_client/src/protocol/protocol.dart' as _i93nt6ra;
import '../account/user_role.dart' as _ie50qh8w;

abstract class UserAccountProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserAccountProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.email,
    required this.phone,
    _ie50qh8w.UserRole? role,
    this.photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _ie50qh8w.UserRole.passenger,
       reliabilityScore = reliabilityScore ?? 100,
       completedRidesCount = completedRidesCount ?? 0,
       cancelledRidesCount = cancelledRidesCount ?? 0,
       noShowCount = noShowCount ?? 0,
       rewardPoints = rewardPoints ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserAccountProfile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserAccountProfileImpl;

  factory UserAccountProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserAccountProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ie50qh8w.UserRole.fromJson((jsonSerialization['role'] as String)),
      photoUrl: jsonSerialization['photoUrl'] as String?,
      reliabilityScore: jsonSerialization['reliabilityScore'] as int?,
      completedRidesCount: jsonSerialization['completedRidesCount'] as int?,
      cancelledRidesCount: jsonSerialization['cancelledRidesCount'] as int?,
      noShowCount: jsonSerialization['noShowCount'] as int?,
      rewardPoints: jsonSerialization['rewardPoints'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  /// The [AuthUser] this TrackShowX profile belongs to.
  _iacc.AuthUser? authUser;

  /// User's full display name.
  String fullName;

  /// Normalized (lowercased) unique email address.
  String email;

  /// User's phone number.
  String phone;

  /// Primary TrackShowX role (driver or passenger).
  _ie50qh8w.UserRole role;

  /// Optional profile photo URL.
  String? photoUrl;

  /// Persisted reliability score (0–100).
  int reliabilityScore;

  /// Total completed rides.
  int completedRidesCount;

  /// Total cancelled rides.
  int cancelledRidesCount;

  /// Total no-show incidents.
  int noShowCount;

  /// Accumulated TrackShowX reward points.
  int rewardPoints;

  /// Timestamp when the profile was created.
  DateTime createdAt;

  /// Timestamp when the profile was last updated.
  DateTime updatedAt;

  /// Returns a shallow copy of this [UserAccountProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserAccountProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserAccountProfile$authUser(),
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserAccountProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      if (photoUrl != null) 'photoUrl': photoUrl,
      'reliabilityScore': reliabilityScore,
      'completedRidesCount': completedRidesCount,
      'cancelledRidesCount': cancelledRidesCount,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserAccountProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      if (photoUrl != null) 'photoUrl': photoUrl,
      'reliabilityScore': reliabilityScore,
      'completedRidesCount': completedRidesCount,
      'cancelledRidesCount': cancelledRidesCount,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserAccountProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedUserAccountProfile$authUser();
}

class _UserAccountProfileImpl extends UserAccountProfile {
  _UserAccountProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         email: email,
         phone: phone,
         role: role,
         photoUrl: photoUrl,
         reliabilityScore: reliabilityScore,
         completedRidesCount: completedRidesCount,
         cancelledRidesCount: cancelledRidesCount,
         noShowCount: noShowCount,
         rewardPoints: rewardPoints,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserAccountProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserAccountProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserAccountProfile$authUser(),
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    Object? photoUrl = _Undefined,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserAccountProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      completedRidesCount: completedRidesCount ?? this.completedRidesCount,
      cancelledRidesCount: cancelledRidesCount ?? this.cancelledRidesCount,
      noShowCount: noShowCount ?? this.noShowCount,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
