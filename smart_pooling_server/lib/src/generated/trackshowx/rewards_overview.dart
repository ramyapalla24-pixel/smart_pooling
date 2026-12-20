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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:smart_pooling_server/src/generated/protocol.dart' as _i5qhe1rr;
import '../rides/reliability_status.dart' as _inqt5el0;
import '../trackshowx/reward_milestone.dart' as _ityemrdl;
import '../trackshowx/user_reward.dart' as _i3y915sm;

abstract class RewardsOverview
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RewardsOverview._({
    required this.reliabilityScore,
    required this.reliabilityStatus,
    required this.rewardPoints,
    required this.completedRides,
    required this.onTimeCount,
    required this.earlyCancelCount,
    required this.earnedBadges,
    required this.milestones,
    required this.hasDemoData,
  });

  factory RewardsOverview({
    required int reliabilityScore,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    required int rewardPoints,
    required int completedRides,
    required int onTimeCount,
    required int earlyCancelCount,
    required List<_i3y915sm.UserReward> earnedBadges,
    required List<_ityemrdl.RewardMilestone> milestones,
    required bool hasDemoData,
  }) = _RewardsOverviewImpl;

  factory RewardsOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardsOverview(
      reliabilityScore: jsonSerialization['reliabilityScore'] as int,
      reliabilityStatus: _inqt5el0.ReliabilityStatus.fromJson(
        (jsonSerialization['reliabilityStatus'] as String),
      ),
      rewardPoints: jsonSerialization['rewardPoints'] as int,
      completedRides: jsonSerialization['completedRides'] as int,
      onTimeCount: jsonSerialization['onTimeCount'] as int,
      earlyCancelCount: jsonSerialization['earlyCancelCount'] as int,
      earnedBadges: _i5qhe1rr.Protocol()
          .deserialize<List<_i3y915sm.UserReward>>(
            jsonSerialization['earnedBadges'],
          ),
      milestones: _i5qhe1rr.Protocol()
          .deserialize<List<_ityemrdl.RewardMilestone>>(
            jsonSerialization['milestones'],
          ),
      hasDemoData: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasDemoData'],
      ),
    );
  }

  int reliabilityScore;

  _inqt5el0.ReliabilityStatus reliabilityStatus;

  int rewardPoints;

  int completedRides;

  int onTimeCount;

  int earlyCancelCount;

  List<_i3y915sm.UserReward> earnedBadges;

  List<_ityemrdl.RewardMilestone> milestones;

  bool hasDemoData;

  /// Returns a shallow copy of this [RewardsOverview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RewardsOverview copyWith({
    int? reliabilityScore,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? rewardPoints,
    int? completedRides,
    int? onTimeCount,
    int? earlyCancelCount,
    List<_i3y915sm.UserReward>? earnedBadges,
    List<_ityemrdl.RewardMilestone>? milestones,
    bool? hasDemoData,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardsOverview',
      'reliabilityScore': reliabilityScore,
      'reliabilityStatus': reliabilityStatus.toJson(),
      'rewardPoints': rewardPoints,
      'completedRides': completedRides,
      'onTimeCount': onTimeCount,
      'earlyCancelCount': earlyCancelCount,
      'earnedBadges': earnedBadges.toJson(valueToJson: (v) => v.toJson()),
      'milestones': milestones.toJson(valueToJson: (v) => v.toJson()),
      'hasDemoData': hasDemoData,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardsOverview',
      'reliabilityScore': reliabilityScore,
      'reliabilityStatus': reliabilityStatus.toJson(),
      'rewardPoints': rewardPoints,
      'completedRides': completedRides,
      'onTimeCount': onTimeCount,
      'earlyCancelCount': earlyCancelCount,
      'earnedBadges': earnedBadges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'milestones': milestones.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'hasDemoData': hasDemoData,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RewardsOverviewImpl extends RewardsOverview {
  _RewardsOverviewImpl({
    required int reliabilityScore,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    required int rewardPoints,
    required int completedRides,
    required int onTimeCount,
    required int earlyCancelCount,
    required List<_i3y915sm.UserReward> earnedBadges,
    required List<_ityemrdl.RewardMilestone> milestones,
    required bool hasDemoData,
  }) : super._(
         reliabilityScore: reliabilityScore,
         reliabilityStatus: reliabilityStatus,
         rewardPoints: rewardPoints,
         completedRides: completedRides,
         onTimeCount: onTimeCount,
         earlyCancelCount: earlyCancelCount,
         earnedBadges: earnedBadges,
         milestones: milestones,
         hasDemoData: hasDemoData,
       );

  /// Returns a shallow copy of this [RewardsOverview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RewardsOverview copyWith({
    int? reliabilityScore,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? rewardPoints,
    int? completedRides,
    int? onTimeCount,
    int? earlyCancelCount,
    List<_i3y915sm.UserReward>? earnedBadges,
    List<_ityemrdl.RewardMilestone>? milestones,
    bool? hasDemoData,
  }) {
    return RewardsOverview(
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      reliabilityStatus: reliabilityStatus ?? this.reliabilityStatus,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      completedRides: completedRides ?? this.completedRides,
      onTimeCount: onTimeCount ?? this.onTimeCount,
      earlyCancelCount: earlyCancelCount ?? this.earlyCancelCount,
      earnedBadges:
          earnedBadges ?? this.earnedBadges.map((e0) => e0.copyWith()).toList(),
      milestones:
          milestones ?? this.milestones.map((e0) => e0.copyWith()).toList(),
      hasDemoData: hasDemoData ?? this.hasDemoData,
    );
  }
}
