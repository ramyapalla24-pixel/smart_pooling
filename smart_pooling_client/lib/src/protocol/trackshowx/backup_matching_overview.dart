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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:smart_pooling_client/src/protocol/protocol.dart' as _i93nt6ra;
import '../trackshowx/backup_match.dart' as _io87remh;
import '../trackshowx/backup_match_status.dart' as _i2xr38s2;
import '../trackshowx/group_fallback_ride.dart' as _ikannrwd;
import '../trackshowx/ride_cancellation.dart' as _ipy9dv8y;

abstract class BackupMatchingOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupMatchingOverview._({
    required this.status,
    this.originalRideId,
    this.latestCancellation,
    required this.suggestions,
    required this.groupFallbacks,
    required this.hasIndividualMatches,
    required this.hasDemoData,
  });

  factory BackupMatchingOverview({
    required _i2xr38s2.BackupMatchStatus status,
    int? originalRideId,
    _ipy9dv8y.RideCancellation? latestCancellation,
    required List<_io87remh.BackupMatch> suggestions,
    required List<_ikannrwd.GroupFallbackRide> groupFallbacks,
    required bool hasIndividualMatches,
    required bool hasDemoData,
  }) = _BackupMatchingOverviewImpl;

  factory BackupMatchingOverview.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return BackupMatchingOverview(
      status: _i2xr38s2.BackupMatchStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      originalRideId: jsonSerialization['originalRideId'] as int?,
      latestCancellation: jsonSerialization['latestCancellation'] == null
          ? null
          : _i93nt6ra.Protocol().deserialize<_ipy9dv8y.RideCancellation>(
              jsonSerialization['latestCancellation'],
            ),
      suggestions: _i93nt6ra.Protocol()
          .deserialize<List<_io87remh.BackupMatch>>(
            jsonSerialization['suggestions'],
          ),
      groupFallbacks: _i93nt6ra.Protocol()
          .deserialize<List<_ikannrwd.GroupFallbackRide>>(
            jsonSerialization['groupFallbacks'],
          ),
      hasIndividualMatches: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasIndividualMatches'],
      ),
      hasDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasDemoData'],
      ),
    );
  }

  _i2xr38s2.BackupMatchStatus status;

  int? originalRideId;

  _ipy9dv8y.RideCancellation? latestCancellation;

  List<_io87remh.BackupMatch> suggestions;

  List<_ikannrwd.GroupFallbackRide> groupFallbacks;

  bool hasIndividualMatches;

  bool hasDemoData;

  /// Returns a shallow copy of this [BackupMatchingOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupMatchingOverview copyWith({
    _i2xr38s2.BackupMatchStatus? status,
    int? originalRideId,
    _ipy9dv8y.RideCancellation? latestCancellation =
        const _UndefinedBackupMatchingOverview$latestCancellation(),
    List<_io87remh.BackupMatch>? suggestions,
    List<_ikannrwd.GroupFallbackRide>? groupFallbacks,
    bool? hasIndividualMatches,
    bool? hasDemoData,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupMatchingOverview',
      'status': status.toJson(),
      if (originalRideId != null) 'originalRideId': originalRideId,
      if (latestCancellation != null)
        'latestCancellation': latestCancellation?.toJson(),
      'suggestions': suggestions.toJson(valueToJson: (v) => v.toJson()),
      'groupFallbacks': groupFallbacks.toJson(valueToJson: (v) => v.toJson()),
      'hasIndividualMatches': hasIndividualMatches,
      'hasDemoData': hasDemoData,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupMatchingOverview',
      'status': status.toJson(),
      if (originalRideId != null) 'originalRideId': originalRideId,
      if (latestCancellation != null)
        'latestCancellation': latestCancellation?.toJsonForProtocol(),
      'suggestions': suggestions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'groupFallbacks': groupFallbacks.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'hasIndividualMatches': hasIndividualMatches,
      'hasDemoData': hasDemoData,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedBackupMatchingOverview$latestCancellation
    extends _isc.UndefinedSentinel
    implements _ipy9dv8y.RideCancellation {
  const _UndefinedBackupMatchingOverview$latestCancellation();
}

class _BackupMatchingOverviewImpl extends BackupMatchingOverview {
  _BackupMatchingOverviewImpl({
    required _i2xr38s2.BackupMatchStatus status,
    int? originalRideId,
    _ipy9dv8y.RideCancellation? latestCancellation,
    required List<_io87remh.BackupMatch> suggestions,
    required List<_ikannrwd.GroupFallbackRide> groupFallbacks,
    required bool hasIndividualMatches,
    required bool hasDemoData,
  }) : super._(
         status: status,
         originalRideId: originalRideId,
         latestCancellation: latestCancellation,
         suggestions: suggestions,
         groupFallbacks: groupFallbacks,
         hasIndividualMatches: hasIndividualMatches,
         hasDemoData: hasDemoData,
       );

  /// Returns a shallow copy of this [BackupMatchingOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupMatchingOverview copyWith({
    _i2xr38s2.BackupMatchStatus? status,
    Object? originalRideId = _Undefined,
    _ipy9dv8y.RideCancellation? latestCancellation =
        const _UndefinedBackupMatchingOverview$latestCancellation(),
    List<_io87remh.BackupMatch>? suggestions,
    List<_ikannrwd.GroupFallbackRide>? groupFallbacks,
    bool? hasIndividualMatches,
    bool? hasDemoData,
  }) {
    return BackupMatchingOverview(
      status: status ?? this.status,
      originalRideId: originalRideId is int?
          ? originalRideId
          : this.originalRideId,
      latestCancellation: latestCancellation is _isc.UndefinedSentinel
          ? this.latestCancellation?.copyWith()
          : latestCancellation,
      suggestions:
          suggestions ?? this.suggestions.map((e0) => e0.copyWith()).toList(),
      groupFallbacks:
          groupFallbacks ??
          this.groupFallbacks.map((e0) => e0.copyWith()).toList(),
      hasIndividualMatches: hasIndividualMatches ?? this.hasIndividualMatches,
      hasDemoData: hasDemoData ?? this.hasDemoData,
    );
  }
}
