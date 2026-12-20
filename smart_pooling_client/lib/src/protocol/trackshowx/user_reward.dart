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

abstract class UserReward
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserReward._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.badgeKey,
    required this.title,
    required this.description,
    required this.points,
    required this.category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) : isDemoData = isDemoData ?? false,
       earnedAt = earnedAt ?? DateTime.now();

  factory UserReward({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String badgeKey,
    required String title,
    required String description,
    required int points,
    required String category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) = _UserRewardImpl;

  factory UserReward.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserReward(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      badgeKey: jsonSerialization['badgeKey'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      points: jsonSerialization['points'] as int,
      category: jsonSerialization['category'] as String,
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String badgeKey;

  String title;

  String description;

  int points;

  String category;

  bool isDemoData;

  DateTime earnedAt;

  /// Returns a shallow copy of this [UserReward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserReward copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserReward$authUser(),
    String? badgeKey,
    String? title,
    String? description,
    int? points,
    String? category,
    bool? isDemoData,
    DateTime? earnedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'points': points,
      'category': category,
      'isDemoData': isDemoData,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'points': points,
      'category': category,
      'isDemoData': isDemoData,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserReward$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedUserReward$authUser();
}

class _UserRewardImpl extends UserReward {
  _UserRewardImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String badgeKey,
    required String title,
    required String description,
    required int points,
    required String category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         badgeKey: badgeKey,
         title: title,
         description: description,
         points: points,
         category: category,
         isDemoData: isDemoData,
         earnedAt: earnedAt,
       );

  /// Returns a shallow copy of this [UserReward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserReward copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserReward$authUser(),
    String? badgeKey,
    String? title,
    String? description,
    int? points,
    String? category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) {
    return UserReward(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      badgeKey: badgeKey ?? this.badgeKey,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      category: category ?? this.category,
      isDemoData: isDemoData ?? this.isDemoData,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }
}
