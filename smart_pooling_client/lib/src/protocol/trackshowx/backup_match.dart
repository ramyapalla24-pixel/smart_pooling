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

abstract class BackupMatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupMatch._({
    this.id,
    required this.originalRideId,
    required this.passengerAuthUserId,
    this.passengerAuthUser,
    this.candidateRideId,
    this.candidateDriverAuthUserId,
    required this.candidateDriverName,
    this.candidateDriverPhone,
    required this.candidateReliabilityScore,
    required this.pickupLocation,
    required this.destination,
    required this.scheduledAt,
    required this.vehicleType,
    this.vehicleDetails,
    required this.availableSeats,
    required this.matchScore,
    required this.routeMatchScore,
    required this.timingMatchScore,
    required this.reliabilityWeightScore,
    required this.timeDifferenceMinutes,
    required this.matchReason,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i2xr38s2.BackupMatchStatus.suggested,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory BackupMatch({
    int? id,
    required int originalRideId,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    int? candidateRideId,
    _isc.UuidValue? candidateDriverAuthUserId,
    required String candidateDriverName,
    String? candidateDriverPhone,
    required int candidateReliabilityScore,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    required int availableSeats,
    required int matchScore,
    required int routeMatchScore,
    required int timingMatchScore,
    required int reliabilityWeightScore,
    required int timeDifferenceMinutes,
    required String matchReason,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _BackupMatchImpl;

  factory BackupMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackupMatch(
      id: jsonSerialization['id'] as int?,
      originalRideId: jsonSerialization['originalRideId'] as int,
      passengerAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['passengerAuthUserId'],
      ),
      passengerAuthUser: jsonSerialization['passengerAuthUser'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['passengerAuthUser'],
            ),
      candidateRideId: jsonSerialization['candidateRideId'] as int?,
      candidateDriverAuthUserId:
          jsonSerialization['candidateDriverAuthUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['candidateDriverAuthUserId'],
            ),
      candidateDriverName: jsonSerialization['candidateDriverName'] as String,
      candidateDriverPhone:
          jsonSerialization['candidateDriverPhone'] as String?,
      candidateReliabilityScore:
          jsonSerialization['candidateReliabilityScore'] as int,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      availableSeats: jsonSerialization['availableSeats'] as int,
      matchScore: jsonSerialization['matchScore'] as int,
      routeMatchScore: jsonSerialization['routeMatchScore'] as int,
      timingMatchScore: jsonSerialization['timingMatchScore'] as int,
      reliabilityWeightScore:
          jsonSerialization['reliabilityWeightScore'] as int,
      timeDifferenceMinutes: jsonSerialization['timeDifferenceMinutes'] as int,
      matchReason: jsonSerialization['matchReason'] as String,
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

  _isc.UuidValue passengerAuthUserId;

  _iacc.AuthUser? passengerAuthUser;

  int? candidateRideId;

  _isc.UuidValue? candidateDriverAuthUserId;

  String candidateDriverName;

  String? candidateDriverPhone;

  int candidateReliabilityScore;

  String pickupLocation;

  String destination;

  DateTime scheduledAt;

  _ir0tyr9s.RideVehicleType vehicleType;

  String? vehicleDetails;

  int availableSeats;

  int matchScore;

  int routeMatchScore;

  int timingMatchScore;

  int reliabilityWeightScore;

  int timeDifferenceMinutes;

  String matchReason;

  _i2xr38s2.BackupMatchStatus status;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [BackupMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupMatch copyWith({
    int? id,
    int? originalRideId,
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedBackupMatch$passengerAuthUser(),
    int? candidateRideId,
    _isc.UuidValue? candidateDriverAuthUserId =
        const _isc.$UndefinedUuidValue(),
    String? candidateDriverName,
    String? candidateDriverPhone,
    int? candidateReliabilityScore,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    String? vehicleDetails,
    int? availableSeats,
    int? matchScore,
    int? routeMatchScore,
    int? timingMatchScore,
    int? reliabilityWeightScore,
    int? timeDifferenceMinutes,
    String? matchReason,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupMatch',
      if (id != null) 'id': id,
      'originalRideId': originalRideId,
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      if (candidateRideId != null) 'candidateRideId': candidateRideId,
      if (candidateDriverAuthUserId != null)
        'candidateDriverAuthUserId': candidateDriverAuthUserId?.toJson(),
      'candidateDriverName': candidateDriverName,
      if (candidateDriverPhone != null)
        'candidateDriverPhone': candidateDriverPhone,
      'candidateReliabilityScore': candidateReliabilityScore,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'availableSeats': availableSeats,
      'matchScore': matchScore,
      'routeMatchScore': routeMatchScore,
      'timingMatchScore': timingMatchScore,
      'reliabilityWeightScore': reliabilityWeightScore,
      'timeDifferenceMinutes': timeDifferenceMinutes,
      'matchReason': matchReason,
      'status': status.toJson(),
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupMatch',
      if (id != null) 'id': id,
      'originalRideId': originalRideId,
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      if (candidateRideId != null) 'candidateRideId': candidateRideId,
      if (candidateDriverAuthUserId != null)
        'candidateDriverAuthUserId': candidateDriverAuthUserId?.toJson(),
      'candidateDriverName': candidateDriverName,
      if (candidateDriverPhone != null)
        'candidateDriverPhone': candidateDriverPhone,
      'candidateReliabilityScore': candidateReliabilityScore,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'availableSeats': availableSeats,
      'matchScore': matchScore,
      'routeMatchScore': routeMatchScore,
      'timingMatchScore': timingMatchScore,
      'reliabilityWeightScore': reliabilityWeightScore,
      'timeDifferenceMinutes': timeDifferenceMinutes,
      'matchReason': matchReason,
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

class _UndefinedBackupMatch$passengerAuthUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedBackupMatch$passengerAuthUser();
}

class _BackupMatchImpl extends BackupMatch {
  _BackupMatchImpl({
    int? id,
    required int originalRideId,
    required _isc.UuidValue passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser,
    int? candidateRideId,
    _isc.UuidValue? candidateDriverAuthUserId,
    required String candidateDriverName,
    String? candidateDriverPhone,
    required int candidateReliabilityScore,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    required int availableSeats,
    required int matchScore,
    required int routeMatchScore,
    required int timingMatchScore,
    required int reliabilityWeightScore,
    required int timeDifferenceMinutes,
    required String matchReason,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         originalRideId: originalRideId,
         passengerAuthUserId: passengerAuthUserId,
         passengerAuthUser: passengerAuthUser,
         candidateRideId: candidateRideId,
         candidateDriverAuthUserId: candidateDriverAuthUserId,
         candidateDriverName: candidateDriverName,
         candidateDriverPhone: candidateDriverPhone,
         candidateReliabilityScore: candidateReliabilityScore,
         pickupLocation: pickupLocation,
         destination: destination,
         scheduledAt: scheduledAt,
         vehicleType: vehicleType,
         vehicleDetails: vehicleDetails,
         availableSeats: availableSeats,
         matchScore: matchScore,
         routeMatchScore: routeMatchScore,
         timingMatchScore: timingMatchScore,
         reliabilityWeightScore: reliabilityWeightScore,
         timeDifferenceMinutes: timeDifferenceMinutes,
         matchReason: matchReason,
         status: status,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BackupMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupMatch copyWith({
    Object? id = _Undefined,
    int? originalRideId,
    _isc.UuidValue? passengerAuthUserId,
    _iacc.AuthUser? passengerAuthUser =
        const _UndefinedBackupMatch$passengerAuthUser(),
    Object? candidateRideId = _Undefined,
    _isc.UuidValue? candidateDriverAuthUserId =
        const _isc.$UndefinedUuidValue(),
    String? candidateDriverName,
    Object? candidateDriverPhone = _Undefined,
    int? candidateReliabilityScore,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    Object? vehicleDetails = _Undefined,
    int? availableSeats,
    int? matchScore,
    int? routeMatchScore,
    int? timingMatchScore,
    int? reliabilityWeightScore,
    int? timeDifferenceMinutes,
    String? matchReason,
    _i2xr38s2.BackupMatchStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BackupMatch(
      id: id is int? ? id : this.id,
      originalRideId: originalRideId ?? this.originalRideId,
      passengerAuthUserId: passengerAuthUserId ?? this.passengerAuthUserId,
      passengerAuthUser: passengerAuthUser is _isc.UndefinedSentinel
          ? this.passengerAuthUser?.copyWith()
          : passengerAuthUser,
      candidateRideId: candidateRideId is int?
          ? candidateRideId
          : this.candidateRideId,
      candidateDriverAuthUserId:
          candidateDriverAuthUserId is _isc.UndefinedSentinel
          ? this.candidateDriverAuthUserId
          : candidateDriverAuthUserId,
      candidateDriverName: candidateDriverName ?? this.candidateDriverName,
      candidateDriverPhone: candidateDriverPhone is String?
          ? candidateDriverPhone
          : this.candidateDriverPhone,
      candidateReliabilityScore:
          candidateReliabilityScore ?? this.candidateReliabilityScore,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      availableSeats: availableSeats ?? this.availableSeats,
      matchScore: matchScore ?? this.matchScore,
      routeMatchScore: routeMatchScore ?? this.routeMatchScore,
      timingMatchScore: timingMatchScore ?? this.timingMatchScore,
      reliabilityWeightScore:
          reliabilityWeightScore ?? this.reliabilityWeightScore,
      timeDifferenceMinutes:
          timeDifferenceMinutes ?? this.timeDifferenceMinutes,
      matchReason: matchReason ?? this.matchReason,
      status: status ?? this.status,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
