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
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;
import '../trackshowx/backup_match_status.dart' as _i2xr38s2;

abstract class GroupFallbackRide
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupFallbackRide._({
    this.id,
    required this.originalRideId,
    required this.ownerAuthUserId,
    this.ownerAuthUser,
    required this.pickupCorridor,
    required this.destinationCorridor,
    required this.scheduledAt,
    required this.suggestedDriverName,
    this.suggestedDriverPhone,
    required this.suggestedDriverReliabilityScore,
    required this.vehicleType,
    this.vehicleDetails,
    required this.vehicleCapacity,
    required this.memberCount,
    required this.memberNamesCsv,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i2xr38s2.BackupMatchStatus.groupFallback,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory GroupFallbackRide({
    int? id,
    required int originalRideId,
    required _isc.UuidValue ownerAuthUserId,
    _iacc.AuthUser? ownerAuthUser,
    required String pickupCorridor,
    required String destinationCorridor,
    required DateTime scheduledAt,
    required String suggestedDriverName,
    String? suggestedDriverPhone,
    required int suggestedDriverReliabilityScore,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    required int vehicleCapacity,
    required int memberCount,
    required String memberNamesCsv,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _GroupFallbackRideImpl;

  factory GroupFallbackRide.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupFallbackRide(
      id: jsonSerialization['id'] as int?,
      originalRideId: jsonSerialization['originalRideId'] as int,
      ownerAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerAuthUserId'],
      ),
      ownerAuthUser: jsonSerialization['ownerAuthUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['ownerAuthUser'],
            ),
      pickupCorridor: jsonSerialization['pickupCorridor'] as String,
      destinationCorridor: jsonSerialization['destinationCorridor'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      suggestedDriverName: jsonSerialization['suggestedDriverName'] as String,
      suggestedDriverPhone:
          jsonSerialization['suggestedDriverPhone'] as String?,
      suggestedDriverReliabilityScore:
          jsonSerialization['suggestedDriverReliabilityScore'] as int,
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      vehicleCapacity: jsonSerialization['vehicleCapacity'] as int,
      memberCount: jsonSerialization['memberCount'] as int,
      memberNamesCsv: jsonSerialization['memberNamesCsv'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i2xr38s2.BackupMatchStatus.fromJson(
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

  int originalRideId;

  _isc.UuidValue ownerAuthUserId;

  _iacc.AuthUser? ownerAuthUser;

  String pickupCorridor;

  String destinationCorridor;

  DateTime scheduledAt;

  String suggestedDriverName;

  String? suggestedDriverPhone;

  int suggestedDriverReliabilityScore;

  _ir0tyr9s.RideVehicleType vehicleType;

  String? vehicleDetails;

  int vehicleCapacity;

  int memberCount;

  String memberNamesCsv;

  _i2xr38s2.BackupMatchStatus status;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [GroupFallbackRide]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupFallbackRide copyWith({
    int? id,
    int? originalRideId,
    _isc.UuidValue? ownerAuthUserId,
    _iacc.AuthUser? ownerAuthUser =
        const _UndefinedGroupFallbackRide$ownerAuthUser(),
    String? pickupCorridor,
    String? destinationCorridor,
    DateTime? scheduledAt,
    String? suggestedDriverName,
    String? suggestedDriverPhone,
    int? suggestedDriverReliabilityScore,
    _ir0tyr9s.RideVehicleType? vehicleType,
    String? vehicleDetails,
    int? vehicleCapacity,
    int? memberCount,
    String? memberNamesCsv,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupFallbackRide',
      if (id != null) 'id': id,
      'originalRideId': originalRideId,
      'ownerAuthUserId': ownerAuthUserId.toJson(),
      if (ownerAuthUser != null) 'ownerAuthUser': ownerAuthUser?.toJson(),
      'pickupCorridor': pickupCorridor,
      'destinationCorridor': destinationCorridor,
      'scheduledAt': scheduledAt.toJson(),
      'suggestedDriverName': suggestedDriverName,
      if (suggestedDriverPhone != null)
        'suggestedDriverPhone': suggestedDriverPhone,
      'suggestedDriverReliabilityScore': suggestedDriverReliabilityScore,
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'vehicleCapacity': vehicleCapacity,
      'memberCount': memberCount,
      'memberNamesCsv': memberNamesCsv,
      'status': status.toJson(),
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupFallbackRide',
      if (id != null) 'id': id,
      'originalRideId': originalRideId,
      'ownerAuthUserId': ownerAuthUserId.toJson(),
      if (ownerAuthUser != null) 'ownerAuthUser': ownerAuthUser?.toJson(),
      'pickupCorridor': pickupCorridor,
      'destinationCorridor': destinationCorridor,
      'scheduledAt': scheduledAt.toJson(),
      'suggestedDriverName': suggestedDriverName,
      if (suggestedDriverPhone != null)
        'suggestedDriverPhone': suggestedDriverPhone,
      'suggestedDriverReliabilityScore': suggestedDriverReliabilityScore,
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'vehicleCapacity': vehicleCapacity,
      'memberCount': memberCount,
      'memberNamesCsv': memberNamesCsv,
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

class _UndefinedGroupFallbackRide$ownerAuthUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedGroupFallbackRide$ownerAuthUser();
}

class _GroupFallbackRideImpl extends GroupFallbackRide {
  _GroupFallbackRideImpl({
    int? id,
    required int originalRideId,
    required _isc.UuidValue ownerAuthUserId,
    _iacc.AuthUser? ownerAuthUser,
    required String pickupCorridor,
    required String destinationCorridor,
    required DateTime scheduledAt,
    required String suggestedDriverName,
    String? suggestedDriverPhone,
    required int suggestedDriverReliabilityScore,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    required int vehicleCapacity,
    required int memberCount,
    required String memberNamesCsv,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         originalRideId: originalRideId,
         ownerAuthUserId: ownerAuthUserId,
         ownerAuthUser: ownerAuthUser,
         pickupCorridor: pickupCorridor,
         destinationCorridor: destinationCorridor,
         scheduledAt: scheduledAt,
         suggestedDriverName: suggestedDriverName,
         suggestedDriverPhone: suggestedDriverPhone,
         suggestedDriverReliabilityScore: suggestedDriverReliabilityScore,
         vehicleType: vehicleType,
         vehicleDetails: vehicleDetails,
         vehicleCapacity: vehicleCapacity,
         memberCount: memberCount,
         memberNamesCsv: memberNamesCsv,
         status: status,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GroupFallbackRide]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupFallbackRide copyWith({
    Object? id = _Undefined,
    int? originalRideId,
    _isc.UuidValue? ownerAuthUserId,
    _iacc.AuthUser? ownerAuthUser =
        const _UndefinedGroupFallbackRide$ownerAuthUser(),
    String? pickupCorridor,
    String? destinationCorridor,
    DateTime? scheduledAt,
    String? suggestedDriverName,
    Object? suggestedDriverPhone = _Undefined,
    int? suggestedDriverReliabilityScore,
    _ir0tyr9s.RideVehicleType? vehicleType,
    Object? vehicleDetails = _Undefined,
    int? vehicleCapacity,
    int? memberCount,
    String? memberNamesCsv,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GroupFallbackRide(
      id: id is int? ? id : this.id,
      originalRideId: originalRideId ?? this.originalRideId,
      ownerAuthUserId: ownerAuthUserId ?? this.ownerAuthUserId,
      ownerAuthUser: ownerAuthUser is _isc.UndefinedSentinel
          ? this.ownerAuthUser?.copyWith()
          : ownerAuthUser,
      pickupCorridor: pickupCorridor ?? this.pickupCorridor,
      destinationCorridor: destinationCorridor ?? this.destinationCorridor,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      suggestedDriverName: suggestedDriverName ?? this.suggestedDriverName,
      suggestedDriverPhone: suggestedDriverPhone is String?
          ? suggestedDriverPhone
          : this.suggestedDriverPhone,
      suggestedDriverReliabilityScore:
          suggestedDriverReliabilityScore ??
          this.suggestedDriverReliabilityScore,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      vehicleCapacity: vehicleCapacity ?? this.vehicleCapacity,
      memberCount: memberCount ?? this.memberCount,
      memberNamesCsv: memberNamesCsv ?? this.memberNamesCsv,
      status: status ?? this.status,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
