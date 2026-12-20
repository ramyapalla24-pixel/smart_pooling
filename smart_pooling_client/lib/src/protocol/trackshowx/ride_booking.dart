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
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;
import '../trackshowx/booking_status.dart' as _iulzsj5y;

abstract class RideBooking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideBooking._({
    this.id,
    required this.rideId,
    this.ride,
    required this.passengerAuthUserId,
    this.passengerAuthUser,
    required this.driverAuthUserId,
    this.driverAuthUser,
    required this.passengerName,
    required this.driverName,
    this.driverPhone,
    required this.pickupLocation,
    required this.destination,
    required this.scheduledAt,
    required this.vehicleType,
    this.vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsBooked = seatsBooked ?? 1,
       status = status ?? _iulzsj5y.BookingStatus.confirmed,
       driverReliabilityScore = driverReliabilityScore ?? 100,
       passengerReliabilityScore = passengerReliabilityScore ?? 100,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideBooking({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    required _isc.UuidValue driverAuthUserId,
    _iacc.AuthUser? driverAuthUser,
    required String passengerName,
    required String driverName,
    String? driverPhone,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideBookingImpl;

  factory RideBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideBooking(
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
      driverName: jsonSerialization['driverName'] as String,
      driverPhone: jsonSerialization['driverPhone'] as String?,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      seatsBooked: jsonSerialization['seatsBooked'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _iulzsj5y.BookingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      driverReliabilityScore:
          jsonSerialization['driverReliabilityScore'] as int?,
      passengerReliabilityScore:
          jsonSerialization['passengerReliabilityScore'] as int?,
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

  String driverName;

  String? driverPhone;

  String pickupLocation;

  String destination;

  DateTime scheduledAt;

  _ir0tyr9s.RideVehicleType vehicleType;

  String? vehicleDetails;

  int seatsBooked;

  _iulzsj5y.BookingStatus status;

  int driverReliabilityScore;

  int passengerReliabilityScore;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideBooking copyWith({
    int? id,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideBooking$ride(),
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    _isc.UuidValue? driverAuthUserId,
    _iacc.AuthUser? driverAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    String? passengerName,
    String? driverName,
    String? driverPhone,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJson(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      'driverName': driverName,
      if (driverPhone != null) 'driverPhone': driverPhone,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'seatsBooked': seatsBooked,
      'status': status.toJson(),
      'driverReliabilityScore': driverReliabilityScore,
      'passengerReliabilityScore': passengerReliabilityScore,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJsonForProtocol(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      'driverName': driverName,
      if (driverPhone != null) 'driverPhone': driverPhone,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'seatsBooked': seatsBooked,
      'status': status.toJson(),
      'driverReliabilityScore': driverReliabilityScore,
      'passengerReliabilityScore': passengerReliabilityScore,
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

class _UndefinedRideBooking$ride extends _isc.UndefinedSentinel
    implements _i4zwyplh.Ride {
  const _UndefinedRideBooking$ride();
}

class _UndefinedRideBooking$passengerAuthUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedRideBooking$passengerAuthUser();
}

class _RideBookingImpl extends RideBooking {
  _RideBookingImpl({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    required _isc.UuidValue driverAuthUserId,
    _iacc.AuthUser? driverAuthUser,
    required String passengerName,
    required String driverName,
    String? driverPhone,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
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
         driverName: driverName,
         driverPhone: driverPhone,
         pickupLocation: pickupLocation,
         destination: destination,
         scheduledAt: scheduledAt,
         vehicleType: vehicleType,
         vehicleDetails: vehicleDetails,
         seatsBooked: seatsBooked,
         status: status,
         driverReliabilityScore: driverReliabilityScore,
         passengerReliabilityScore: passengerReliabilityScore,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideBooking copyWith({
    Object? id = _Undefined,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideBooking$ride(),
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    _isc.UuidValue? driverAuthUserId,
    _iacc.AuthUser? driverAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    String? passengerName,
    String? driverName,
    Object? driverPhone = _Undefined,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    Object? vehicleDetails = _Undefined,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideBooking(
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
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone is String? ? driverPhone : this.driverPhone,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      seatsBooked: seatsBooked ?? this.seatsBooked,
      status: status ?? this.status,
      driverReliabilityScore:
          driverReliabilityScore ?? this.driverReliabilityScore,
      passengerReliabilityScore:
          passengerReliabilityScore ?? this.passengerReliabilityScore,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
