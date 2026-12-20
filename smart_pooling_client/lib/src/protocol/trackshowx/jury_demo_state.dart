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

abstract class JuryDemoState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JuryDemoState._({
    required this.active,
    required this.stepCompleted,
    this.originalRideId,
    required this.message,
    required this.hasIndividualMatches,
    required this.groupFallbackCreated,
  });

  factory JuryDemoState({
    required bool active,
    required int stepCompleted,
    int? originalRideId,
    required String message,
    required bool hasIndividualMatches,
    required bool groupFallbackCreated,
  }) = _JuryDemoStateImpl;

  factory JuryDemoState.fromJson(Map<String, dynamic> jsonSerialization) {
    return JuryDemoState(
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      stepCompleted: jsonSerialization['stepCompleted'] as int,
      originalRideId: jsonSerialization['originalRideId'] as int?,
      message: jsonSerialization['message'] as String,
      hasIndividualMatches: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasIndividualMatches'],
      ),
      groupFallbackCreated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['groupFallbackCreated'],
      ),
    );
  }

  bool active;

  int stepCompleted;

  int? originalRideId;

  String message;

  bool hasIndividualMatches;

  bool groupFallbackCreated;

  /// Returns a shallow copy of this [JuryDemoState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JuryDemoState copyWith({
    bool? active,
    int? stepCompleted,
    int? originalRideId,
    String? message,
    bool? hasIndividualMatches,
    bool? groupFallbackCreated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JuryDemoState',
      'active': active,
      'stepCompleted': stepCompleted,
      if (originalRideId != null) 'originalRideId': originalRideId,
      'message': message,
      'hasIndividualMatches': hasIndividualMatches,
      'groupFallbackCreated': groupFallbackCreated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JuryDemoState',
      'active': active,
      'stepCompleted': stepCompleted,
      if (originalRideId != null) 'originalRideId': originalRideId,
      'message': message,
      'hasIndividualMatches': hasIndividualMatches,
      'groupFallbackCreated': groupFallbackCreated,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JuryDemoStateImpl extends JuryDemoState {
  _JuryDemoStateImpl({
    required bool active,
    required int stepCompleted,
    int? originalRideId,
    required String message,
    required bool hasIndividualMatches,
    required bool groupFallbackCreated,
  }) : super._(
         active: active,
         stepCompleted: stepCompleted,
         originalRideId: originalRideId,
         message: message,
         hasIndividualMatches: hasIndividualMatches,
         groupFallbackCreated: groupFallbackCreated,
       );

  /// Returns a shallow copy of this [JuryDemoState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JuryDemoState copyWith({
    bool? active,
    int? stepCompleted,
    Object? originalRideId = _Undefined,
    String? message,
    bool? hasIndividualMatches,
    bool? groupFallbackCreated,
  }) {
    return JuryDemoState(
      active: active ?? this.active,
      stepCompleted: stepCompleted ?? this.stepCompleted,
      originalRideId: originalRideId is int?
          ? originalRideId
          : this.originalRideId,
      message: message ?? this.message,
      hasIndividualMatches: hasIndividualMatches ?? this.hasIndividualMatches,
      groupFallbackCreated: groupFallbackCreated ?? this.groupFallbackCreated,
    );
  }
}
