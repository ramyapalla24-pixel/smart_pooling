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
import '../trackshowx/cancellation_type.dart' as _i98onudg;

abstract class RideCancellation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideCancellation._({
    this.id,
    required this.rideId,
    this.bookingId,
    required this.cancelledByAuthUserId,
    this.cancelledByAuthUser,
    required this.cancelledByRole,
    required this.cancellationType,
    required this.pickupLocation,
    required this.destination,
    required this.reason,
    required this.hoursBeforeRide,
    required this.scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) : backupTriggered = backupTriggered ?? false,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RideCancellation({
    int? id,
    required int rideId,
    int? bookingId,
    required _isc.UuidValue cancelledByAuthUserId,
    _iacc.AuthUser? cancelledByAuthUser,
    required _ie50qh8w.UserRole cancelledByRole,
    required _i98onudg.CancellationType cancellationType,
    required String pickupLocation,
    required String destination,
    required String reason,
    required double hoursBeforeRide,
    required int scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) = _RideCancellationImpl;

  factory RideCancellation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideCancellation(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      bookingId: jsonSerialization['bookingId'] as int?,
      cancelledByAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['cancelledByAuthUserId'],
      ),
      cancelledByAuthUser: jsonSerialization['cancelledByAuthUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['cancelledByAuthUser'],
            ),
      cancelledByRole: _ie50qh8w.UserRole.fromJson(
        (jsonSerialization['cancelledByRole'] as String),
      ),
      cancellationType: _i98onudg.CancellationType.fromJson(
        (jsonSerialization['cancellationType'] as String),
      ),
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      reason: jsonSerialization['reason'] as String,
      hoursBeforeRide: (jsonSerialization['hoursBeforeRide'] as num).toDouble(),
      scoreDelta: jsonSerialization['scoreDelta'] as int,
      backupTriggered: jsonSerialization['backupTriggered'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['backupTriggered'],
            ),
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

  int rideId;

  int? bookingId;

  _isc.UuidValue cancelledByAuthUserId;

  _iacc.AuthUser? cancelledByAuthUser;

  _ie50qh8w.UserRole cancelledByRole;

  _i98onudg.CancellationType cancellationType;

  String pickupLocation;

  String destination;

  String reason;

  double hoursBeforeRide;

  int scoreDelta;

  bool backupTriggered;

  bool isDemoData;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideCancellation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideCancellation copyWith({
    int? id,
    int? rideId,
    int? bookingId,
    _isc.UuidValue? cancelledByAuthUserId,
    _iacc.AuthUser? cancelledByAuthUser =
        const _UndefinedRideCancellation$cancelledByAuthUser(),
    _ie50qh8w.UserRole? cancelledByRole,
    _i98onudg.CancellationType? cancellationType,
    String? pickupLocation,
    String? destination,
    String? reason,
    double? hoursBeforeRide,
    int? scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideCancellation',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (bookingId != null) 'bookingId': bookingId,
      'cancelledByAuthUserId': cancelledByAuthUserId.toJson(),
      if (cancelledByAuthUser != null)
        'cancelledByAuthUser': cancelledByAuthUser?.toJson(),
      'cancelledByRole': cancelledByRole.toJson(),
      'cancellationType': cancellationType.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'reason': reason,
      'hoursBeforeRide': hoursBeforeRide,
      'scoreDelta': scoreDelta,
      'backupTriggered': backupTriggered,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideCancellation',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (bookingId != null) 'bookingId': bookingId,
      'cancelledByAuthUserId': cancelledByAuthUserId.toJson(),
      if (cancelledByAuthUser != null)
        'cancelledByAuthUser': cancelledByAuthUser?.toJson(),
      'cancelledByRole': cancelledByRole.toJson(),
      'cancellationType': cancellationType.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'reason': reason,
      'hoursBeforeRide': hoursBeforeRide,
      'scoreDelta': scoreDelta,
      'backupTriggered': backupTriggered,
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

class _UndefinedRideCancellation$cancelledByAuthUser
    extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedRideCancellation$cancelledByAuthUser();
}

class _RideCancellationImpl extends RideCancellation {
  _RideCancellationImpl({
    int? id,
    required int rideId,
    int? bookingId,
    required _isc.UuidValue cancelledByAuthUserId,
    _iacc.AuthUser? cancelledByAuthUser,
    required _ie50qh8w.UserRole cancelledByRole,
    required _i98onudg.CancellationType cancellationType,
    required String pickupLocation,
    required String destination,
    required String reason,
    required double hoursBeforeRide,
    required int scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         bookingId: bookingId,
         cancelledByAuthUserId: cancelledByAuthUserId,
         cancelledByAuthUser: cancelledByAuthUser,
         cancelledByRole: cancelledByRole,
         cancellationType: cancellationType,
         pickupLocation: pickupLocation,
         destination: destination,
         reason: reason,
         hoursBeforeRide: hoursBeforeRide,
         scoreDelta: scoreDelta,
         backupTriggered: backupTriggered,
         isDemoData: isDemoData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideCancellation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideCancellation copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? bookingId = _Undefined,
    _isc.UuidValue? cancelledByAuthUserId,
    _iacc.AuthUser? cancelledByAuthUser =
        const _UndefinedRideCancellation$cancelledByAuthUser(),
    _ie50qh8w.UserRole? cancelledByRole,
    _i98onudg.CancellationType? cancellationType,
    String? pickupLocation,
    String? destination,
    String? reason,
    double? hoursBeforeRide,
    int? scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) {
    return RideCancellation(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      bookingId: bookingId is int? ? bookingId : this.bookingId,
      cancelledByAuthUserId:
          cancelledByAuthUserId ?? this.cancelledByAuthUserId,
      cancelledByAuthUser: cancelledByAuthUser is _isc.UndefinedSentinel
          ? this.cancelledByAuthUser?.copyWith()
          : cancelledByAuthUser,
      cancelledByRole: cancelledByRole ?? this.cancelledByRole,
      cancellationType: cancellationType ?? this.cancellationType,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      reason: reason ?? this.reason,
      hoursBeforeRide: hoursBeforeRide ?? this.hoursBeforeRide,
      scoreDelta: scoreDelta ?? this.scoreDelta,
      backupTriggered: backupTriggered ?? this.backupTriggered,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
