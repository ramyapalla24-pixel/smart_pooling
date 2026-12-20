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
import '../account/user_account_profile.dart' as _i0vlay6l;
import '../rides/reliability_status.dart' as _inqt5el0;
import '../trackshowx/reliability_score_log.dart' as _ia83440c;

abstract class ProfileOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileOverview._({
    required this.profile,
    required this.reliabilityStatus,
    required this.completedRides,
    required this.upcomingRides,
    required this.cancelledRides,
    required this.noShowCount,
    required this.rewardPoints,
    required this.scoreHistory,
  });

  factory ProfileOverview({
    required _i0vlay6l.UserAccountProfile profile,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    required int completedRides,
    required int upcomingRides,
    required int cancelledRides,
    required int noShowCount,
    required int rewardPoints,
    required List<_ia83440c.ReliabilityScoreLog> scoreHistory,
  }) = _ProfileOverviewImpl;

  factory ProfileOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileOverview(
      profile: _i93nt6ra.Protocol().deserialize<_i0vlay6l.UserAccountProfile>(
        jsonSerialization['profile'],
      ),
      reliabilityStatus: _inqt5el0.ReliabilityStatus.fromJson(
        (jsonSerialization['reliabilityStatus'] as String),
      ),
      completedRides: jsonSerialization['completedRides'] as int,
      upcomingRides: jsonSerialization['upcomingRides'] as int,
      cancelledRides: jsonSerialization['cancelledRides'] as int,
      noShowCount: jsonSerialization['noShowCount'] as int,
      rewardPoints: jsonSerialization['rewardPoints'] as int,
      scoreHistory: _i93nt6ra.Protocol()
          .deserialize<List<_ia83440c.ReliabilityScoreLog>>(
            jsonSerialization['scoreHistory'],
          ),
    );
  }

  _i0vlay6l.UserAccountProfile profile;

  _inqt5el0.ReliabilityStatus reliabilityStatus;

  int completedRides;

  int upcomingRides;

  int cancelledRides;

  int noShowCount;

  int rewardPoints;

  List<_ia83440c.ReliabilityScoreLog> scoreHistory;

  /// Returns a shallow copy of this [ProfileOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileOverview copyWith({
    _i0vlay6l.UserAccountProfile? profile,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? completedRides,
    int? upcomingRides,
    int? cancelledRides,
    int? noShowCount,
    int? rewardPoints,
    List<_ia83440c.ReliabilityScoreLog>? scoreHistory,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileOverview',
      'profile': profile.toJson(),
      'reliabilityStatus': reliabilityStatus.toJson(),
      'completedRides': completedRides,
      'upcomingRides': upcomingRides,
      'cancelledRides': cancelledRides,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'scoreHistory': scoreHistory.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileOverview',
      'profile': profile.toJsonForProtocol(),
      'reliabilityStatus': reliabilityStatus.toJson(),
      'completedRides': completedRides,
      'upcomingRides': upcomingRides,
      'cancelledRides': cancelledRides,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'scoreHistory': scoreHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileOverviewImpl extends ProfileOverview {
  _ProfileOverviewImpl({
    required _i0vlay6l.UserAccountProfile profile,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    required int completedRides,
    required int upcomingRides,
    required int cancelledRides,
    required int noShowCount,
    required int rewardPoints,
    required List<_ia83440c.ReliabilityScoreLog> scoreHistory,
  }) : super._(
         profile: profile,
         reliabilityStatus: reliabilityStatus,
         completedRides: completedRides,
         upcomingRides: upcomingRides,
         cancelledRides: cancelledRides,
         noShowCount: noShowCount,
         rewardPoints: rewardPoints,
         scoreHistory: scoreHistory,
       );

  /// Returns a shallow copy of this [ProfileOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileOverview copyWith({
    _i0vlay6l.UserAccountProfile? profile,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? completedRides,
    int? upcomingRides,
    int? cancelledRides,
    int? noShowCount,
    int? rewardPoints,
    List<_ia83440c.ReliabilityScoreLog>? scoreHistory,
  }) {
    return ProfileOverview(
      profile: profile ?? this.profile.copyWith(),
      reliabilityStatus: reliabilityStatus ?? this.reliabilityStatus,
      completedRides: completedRides ?? this.completedRides,
      upcomingRides: upcomingRides ?? this.upcomingRides,
      cancelledRides: cancelledRides ?? this.cancelledRides,
      noShowCount: noShowCount ?? this.noShowCount,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      scoreHistory:
          scoreHistory ?? this.scoreHistory.map((e0) => e0.copyWith()).toList(),
    );
  }
}
