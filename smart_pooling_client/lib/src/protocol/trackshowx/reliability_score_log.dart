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

abstract class ReliabilityScoreLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReliabilityScoreLog._({
    this.id,
    required this.authUserId,
    this.authUser,
    this.rideId,
    required this.eventType,
    required this.scoreDelta,
    required this.previousScore,
    required this.newScore,
    required this.reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) : isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ReliabilityScoreLog({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    int? rideId,
    required String eventType,
    required int scoreDelta,
    required int previousScore,
    required int newScore,
    required String reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) = _ReliabilityScoreLogImpl;

  factory ReliabilityScoreLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReliabilityScoreLog(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      rideId: jsonSerialization['rideId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      scoreDelta: jsonSerialization['scoreDelta'] as int,
      previousScore: jsonSerialization['previousScore'] as int,
      newScore: jsonSerialization['newScore'] as int,
      reason: jsonSerialization['reason'] as String,
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int? rideId;

  String eventType;

  int scoreDelta;

  int previousScore;

  int newScore;

  String reason;

  bool isDemoData;

  DateTime createdAt;

  /// Returns a shallow copy of this [ReliabilityScoreLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReliabilityScoreLog copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedReliabilityScoreLog$authUser(),
    int? rideId,
    String? eventType,
    int? scoreDelta,
    int? previousScore,
    int? newScore,
    String? reason,
    bool? isDemoData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityScoreLog',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'scoreDelta': scoreDelta,
      'previousScore': previousScore,
      'newScore': newScore,
      'reason': reason,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityScoreLog',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'scoreDelta': scoreDelta,
      'previousScore': previousScore,
      'newScore': newScore,
      'reason': reason,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedReliabilityScoreLog$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedReliabilityScoreLog$authUser();
}

class _ReliabilityScoreLogImpl extends ReliabilityScoreLog {
  _ReliabilityScoreLogImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    int? rideId,
    required String eventType,
    required int scoreDelta,
    required int previousScore,
    required int newScore,
    required String reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         rideId: rideId,
         eventType: eventType,
         scoreDelta: scoreDelta,
         previousScore: previousScore,
         newScore: newScore,
         reason: reason,
         isDemoData: isDemoData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReliabilityScoreLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReliabilityScoreLog copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedReliabilityScoreLog$authUser(),
    Object? rideId = _Undefined,
    String? eventType,
    int? scoreDelta,
    int? previousScore,
    int? newScore,
    String? reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) {
    return ReliabilityScoreLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      rideId: rideId is int? ? rideId : this.rideId,
      eventType: eventType ?? this.eventType,
      scoreDelta: scoreDelta ?? this.scoreDelta,
      previousScore: previousScore ?? this.previousScore,
      newScore: newScore ?? this.newScore,
      reason: reason ?? this.reason,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
