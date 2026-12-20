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
import '../rides/ride.dart' as _i4zwyplh;
import '../trackshowx/join_request_status.dart' as _iic8cnhv;

abstract class RideJoinRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideJoinRequest._({
    this.id,
    required this.rideId,
    this.ride,
    required this.passengerAuthUserId,
    this.passengerAuthUser,
    required this.driverAuthUserId,
    this.driverAuthUser,
    required this.passengerName,
    this.passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    this.message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : passengerReliabilityScore = passengerReliabilityScore ?? 100,
       seatsRequested = seatsRequested ?? 1,
       status = status ?? _iic8cnhv.JoinRequestStatus.pending,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideJoinRequest({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    required _isc.UuidValue driverAuthUserId,
    _iacc.AuthUser? driverAuthUser,
    required String passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideJoinRequestImpl;

  factory RideJoinRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideJoinRequest(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      ride: jsonSerialization['ride'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_i4zwyplh.Ride>(
              jsonSerialization['ride'],
            ),
      passengerAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['passengerAuthUserId'],
      ),
      passengerAuthUser: jsonSerialization['passengerAuthUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['passengerAuthUser'],
            ),
      driverAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['driverAuthUserId'],
      ),
      driverAuthUser: jsonSerialization['driverAuthUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['driverAuthUser'],
            ),
      passengerName: jsonSerialization['passengerName'] as String,
      passengerPhone: jsonSerialization['passengerPhone'] as String?,
      passengerReliabilityScore:
          jsonSerialization['passengerReliabilityScore'] as int?,
      seatsRequested: jsonSerialization['seatsRequested'] as int?,
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _iic8cnhv.JoinRequestStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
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

  int rideId;

  _i4zwyplh.Ride? ride;

  _isc.UuidValue passengerAuthUserId;

  _iacc.AuthUser? passengerAuthUser;

  _isc.UuidValue driverAuthUserId;

  _iacc.AuthUser? driverAuthUser;

  String passengerName;

  String? passengerPhone;

  int passengerReliabilityScore;

  int seatsRequested;

  String? message;

  _iic8cnhv.JoinRequestStatus status;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RideJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideJoinRequest copyWith({
    int? id,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideJoinRequest$ride(),
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    _isc.UuidValue? driverAuthUserId,
    _iacc.AuthUser? driverAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    String? passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideJoinRequest',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJson(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      if (passengerPhone != null) 'passengerPhone': passengerPhone,
      'passengerReliabilityScore': passengerReliabilityScore,
      'seatsRequested': seatsRequested,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideJoinRequest',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJsonForProtocol(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      if (passengerPhone != null) 'passengerPhone': passengerPhone,
      'passengerReliabilityScore': passengerReliabilityScore,
      'seatsRequested': seatsRequested,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'isDemoData': isDemoData,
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

class _UndefinedRideJoinRequest$ride extends _isc.UndefinedSentinel
    implements _i4zwyplh.Ride {
  const _UndefinedRideJoinRequest$ride();
}

class _UndefinedRideJoinRequest$passengerAuthUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedRideJoinRequest$passengerAuthUser();
}

class _RideJoinRequestImpl extends RideJoinRequest {
  _RideJoinRequestImpl({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    required _isc.UuidValue driverAuthUserId,
    _iacc.AuthUser? driverAuthUser,
    required String passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         ride: ride,
         passengerAuthUserId: passengerAuthUserId,
         passengerAuthUser: passengerAuthUser,
         driverAuthUserId: driverAuthUserId,
         driverAuthUser: driverAuthUser,
         passengerName: passengerName,
         passengerPhone: passengerPhone,
         passengerReliabilityScore: passengerReliabilityScore,
         seatsRequested: seatsRequested,
         message: message,
         status: status,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideJoinRequest copyWith({
    Object? id = _Undefined,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideJoinRequest$ride(),
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    _isc.UuidValue? driverAuthUserId,
    _iacc.AuthUser? driverAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    String? passengerName,
    Object? passengerPhone = _Undefined,
    int? passengerReliabilityScore,
    int? seatsRequested,
    Object? message = _Undefined,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideJoinRequest(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      ride: ride is _isc.UndefinedSentinel ? this.ride?.copyWith() : ride,
      passengerAuthUserId: passengerAuthUserId ?? this.passengerAuthUserId,
      passengerAuthUser: passengerAuthUser is _isc.UndefinedSentinel
          ? this.passengerAuthUser?.copyWith()
          : passengerAuthUser,
      driverAuthUserId: driverAuthUserId ?? this.driverAuthUserId,
      driverAuthUser: driverAuthUser is _isc.UndefinedSentinel
          ? this.driverAuthUser?.copyWith()
          : driverAuthUser,
      passengerName: passengerName ?? this.passengerName,
      passengerPhone: passengerPhone is String?
          ? passengerPhone
          : this.passengerPhone,
      passengerReliabilityScore:
          passengerReliabilityScore ?? this.passengerReliabilityScore,
      seatsRequested: seatsRequested ?? this.seatsRequested,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
