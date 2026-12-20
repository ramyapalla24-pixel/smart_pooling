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
import '../rides/ride_role.dart' as _i6y90kpn;
import '../rides/ride_status.dart' as _i8curxbw;
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;

abstract class Ride
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ride._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.vehicleType,
    required this.role,
    required this.status,
    required this.pickupLocation,
    required this.destination,
    required this.scheduledAt,
    required this.partnerName,
    this.partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    this.vehicleDetails,
    int? driverReliabilityScore,
    this.sourceRideId,
    this.estimatedFare,
    this.notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsAvailable = seatsAvailable ?? 1,
       totalSeats = totalSeats ?? 1,
       driverReliabilityScore = driverReliabilityScore ?? 100,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Ride({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _ir0tyr9s.RideVehicleType vehicleType,
    required _i6y90kpn.RideRole role,
    required _i8curxbw.RideStatus status,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      role: _i6y90kpn.RideRole.fromJson((jsonSerialization['role'] as String)),
      status: _i8curxbw.RideStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      partnerName: jsonSerialization['partnerName'] as String,
      partnerPhone: jsonSerialization['partnerPhone'] as String?,
      seatsAvailable: jsonSerialization['seatsAvailable'] as int?,
      totalSeats: jsonSerialization['totalSeats'] as int?,
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      driverReliabilityScore:
          jsonSerialization['driverReliabilityScore'] as int?,
      sourceRideId: jsonSerialization['sourceRideId'] as int?,
      estimatedFare: (jsonSerialization['estimatedFare'] as num?)?.toDouble(),
      notes: jsonSerialization['notes'] as String?,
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

  _isc.UuidValue authUserId;

  /// The [AuthUser] who owns this ride record.
  _iacc.AuthUser? authUser;

  /// Car or bike pooling.
  _ir0tyr9s.RideVehicleType vehicleType;

  /// Whether the user is riding or offering (driving).
  _i6y90kpn.RideRole role;

  /// Current lifecycle status of the ride.
  _i8curxbw.RideStatus status;

  /// Pickup location name or address.
  String pickupLocation;

  /// Destination name or address.
  String destination;

  /// Scheduled date and time (UTC).
  DateTime scheduledAt;

  /// Ride partner's display name.
  String partnerName;

  /// Optional contact phone number for the partner.
  String? partnerPhone;

  /// Available seats (for offered rides) or seats reserved.
  int seatsAvailable;

  /// Original total seats configured when creating the ride.
  int totalSeats;

  /// Vehicle make, model, color, or registration plate.
  String? vehicleDetails;

  /// Driver's reliability score snapshot (0–100).
  int driverReliabilityScore;

  /// Optional link to the driver's offered ride ID (for passenger copies).
  int? sourceRideId;

  /// Optional estimated cost per seat.
  double? estimatedFare;

  /// Optional trip notes or meeting instructions.
  String? notes;

  /// True when inserted explicitly as sample/demo data.
  bool isDemoData;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ride copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedRide$authUser(),
    _ir0tyr9s.RideVehicleType? vehicleType,
    _i6y90kpn.RideRole? role,
    _i8curxbw.RideStatus? status,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    String? partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'vehicleType': vehicleType.toJson(),
      'role': role.toJson(),
      'status': status.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'partnerName': partnerName,
      if (partnerPhone != null) 'partnerPhone': partnerPhone,
      'seatsAvailable': seatsAvailable,
      'totalSeats': totalSeats,
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'driverReliabilityScore': driverReliabilityScore,
      if (sourceRideId != null) 'sourceRideId': sourceRideId,
      if (estimatedFare != null) 'estimatedFare': estimatedFare,
      if (notes != null) 'notes': notes,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'vehicleType': vehicleType.toJson(),
      'role': role.toJson(),
      'status': status.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'partnerName': partnerName,
      if (partnerPhone != null) 'partnerPhone': partnerPhone,
      'seatsAvailable': seatsAvailable,
      'totalSeats': totalSeats,
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'driverReliabilityScore': driverReliabilityScore,
      if (sourceRideId != null) 'sourceRideId': sourceRideId,
      if (estimatedFare != null) 'estimatedFare': estimatedFare,
      if (notes != null) 'notes': notes,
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

class _UndefinedRide$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedRide$authUser();
}

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _ir0tyr9s.RideVehicleType vehicleType,
    required _i6y90kpn.RideRole role,
    required _i8curxbw.RideStatus status,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         vehicleType: vehicleType,
         role: role,
         status: status,
         pickupLocation: pickupLocation,
         destination: destination,
         scheduledAt: scheduledAt,
         partnerName: partnerName,
         partnerPhone: partnerPhone,
         seatsAvailable: seatsAvailable,
         totalSeats: totalSeats,
         vehicleDetails: vehicleDetails,
         driverReliabilityScore: driverReliabilityScore,
         sourceRideId: sourceRideId,
         estimatedFare: estimatedFare,
         notes: notes,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedRide$authUser(),
    _ir0tyr9s.RideVehicleType? vehicleType,
    _i6y90kpn.RideRole? role,
    _i8curxbw.RideStatus? status,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    String? partnerName,
    Object? partnerPhone = _Undefined,
    int? seatsAvailable,
    int? totalSeats,
    Object? vehicleDetails = _Undefined,
    int? driverReliabilityScore,
    Object? sourceRideId = _Undefined,
    Object? estimatedFare = _Undefined,
    Object? notes = _Undefined,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      vehicleType: vehicleType ?? this.vehicleType,
      role: role ?? this.role,
      status: status ?? this.status,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      partnerName: partnerName ?? this.partnerName,
      partnerPhone: partnerPhone is String? ? partnerPhone : this.partnerPhone,
      seatsAvailable: seatsAvailable ?? this.seatsAvailable,
      totalSeats: totalSeats ?? this.totalSeats,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      driverReliabilityScore:
          driverReliabilityScore ?? this.driverReliabilityScore,
      sourceRideId: sourceRideId is int? ? sourceRideId : this.sourceRideId,
      estimatedFare: estimatedFare is double?
          ? estimatedFare
          : this.estimatedFare,
      notes: notes is String? ? notes : this.notes,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
