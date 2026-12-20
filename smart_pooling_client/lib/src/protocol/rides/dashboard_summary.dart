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
import '../account/user_role.dart' as _ie50qh8w;
import '../rides/reliability_status.dart' as _inqt5el0;
import '../rides/ride.dart' as _i4zwyplh;
import '../trackshowx/reliability_score_log.dart' as _ia83440c;

abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.fullName,
    required this.email,
    required this.phone,
    _ie50qh8w.UserRole? role,
    required this.reliabilityScore,
    required this.reliabilityStatus,
    int? rewardPoints,
    required this.completedRides,
    required this.upcomingRidesCount,
    required this.cancelledRides,
    int? noShowCount,
    required this.totalHistoryRides,
    required this.unreadNotifications,
    int? pendingJoinRequestsCount,
    int? activeBackupMatchesCount,
    required this.hasDemoData,
    required this.upcomingRides,
    required this.recentRides,
    required this.scoreHistory,
  }) : role = role ?? _ie50qh8w.UserRole.passenger,
       rewardPoints = rewardPoints ?? 0,
       noShowCount = noShowCount ?? 0,
       pendingJoinRequestsCount = pendingJoinRequestsCount ?? 0,
       activeBackupMatchesCount = activeBackupMatchesCount ?? 0;

  factory DashboardSummary({
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    required int reliabilityScore,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    int? rewardPoints,
    required int completedRides,
    required int upcomingRidesCount,
    required int cancelledRides,
    int? noShowCount,
    required int totalHistoryRides,
    required int unreadNotifications,
    int? pendingJoinRequestsCount,
    int? activeBackupMatchesCount,
    required bool hasDemoData,
    required List<_i4zwyplh.Ride> upcomingRides,
    required List<_i4zwyplh.Ride> recentRides,
    required List<_ia83440c.ReliabilityScoreLog> scoreHistory,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ie50qh8w.UserRole.fromJson((jsonSerialization['role'] as String)),
      reliabilityScore: jsonSerialization['reliabilityScore'] as int,
      reliabilityStatus: _inqt5el0.ReliabilityStatus.fromJson(
        (jsonSerialization['reliabilityStatus'] as String),
      ),
      rewardPoints: jsonSerialization['rewardPoints'] as int?,
      completedRides: jsonSerialization['completedRides'] as int,
      upcomingRidesCount: jsonSerialization['upcomingRidesCount'] as int,
      cancelledRides: jsonSerialization['cancelledRides'] as int,
      noShowCount: jsonSerialization['noShowCount'] as int?,
      totalHistoryRides: jsonSerialization['totalHistoryRides'] as int,
      unreadNotifications: jsonSerialization['unreadNotifications'] as int,
      pendingJoinRequestsCount:
          jsonSerialization['pendingJoinRequestsCount'] as int?,
      activeBackupMatchesCount:
          jsonSerialization['activeBackupMatchesCount'] as int?,
      hasDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasDemoData'],
      ),
      upcomingRides: _i93nt6ra.Protocol().deserialize<List<_i4zwyplh.Ride>>(
        jsonSerialization['upcomingRides'],
      ),
      recentRides: _i93nt6ra.Protocol().deserialize<List<_i4zwyplh.Ride>>(
        jsonSerialization['recentRides'],
      ),
      scoreHistory: _i93nt6ra.Protocol()
          .deserialize<List<_ia83440c.ReliabilityScoreLog>>(
            jsonSerialization['scoreHistory'],
          ),
    );
  }

  String fullName;

  String email;

  String phone;

  _ie50qh8w.UserRole role;

  int reliabilityScore;

  _inqt5el0.ReliabilityStatus reliabilityStatus;

  int rewardPoints;

  int completedRides;

  int upcomingRidesCount;

  int cancelledRides;

  int noShowCount;

  int totalHistoryRides;

  int unreadNotifications;

  int pendingJoinRequestsCount;

  int activeBackupMatchesCount;

  bool hasDemoData;

  List<_i4zwyplh.Ride> upcomingRides;

  List<_i4zwyplh.Ride> recentRides;

  List<_ia83440c.ReliabilityScoreLog> scoreHistory;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    int? reliabilityScore,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? rewardPoints,
    int? completedRides,
    int? upcomingRidesCount,
    int? cancelledRides,
    int? noShowCount,
    int? totalHistoryRides,
    int? unreadNotifications,
    int? pendingJoinRequestsCount,
    int? activeBackupMatchesCount,
    bool? hasDemoData,
    List<_i4zwyplh.Ride>? upcomingRides,
    List<_i4zwyplh.Ride>? recentRides,
    List<_ia83440c.ReliabilityScoreLog>? scoreHistory,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      'reliabilityScore': reliabilityScore,
      'reliabilityStatus': reliabilityStatus.toJson(),
      'rewardPoints': rewardPoints,
      'completedRides': completedRides,
      'upcomingRidesCount': upcomingRidesCount,
      'cancelledRides': cancelledRides,
      'noShowCount': noShowCount,
      'totalHistoryRides': totalHistoryRides,
      'unreadNotifications': unreadNotifications,
      'pendingJoinRequestsCount': pendingJoinRequestsCount,
      'activeBackupMatchesCount': activeBackupMatchesCount,
      'hasDemoData': hasDemoData,
      'upcomingRides': upcomingRides.toJson(valueToJson: (v) => v.toJson()),
      'recentRides': recentRides.toJson(valueToJson: (v) => v.toJson()),
      'scoreHistory': scoreHistory.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      'reliabilityScore': reliabilityScore,
      'reliabilityStatus': reliabilityStatus.toJson(),
      'rewardPoints': rewardPoints,
      'completedRides': completedRides,
      'upcomingRidesCount': upcomingRidesCount,
      'cancelledRides': cancelledRides,
      'noShowCount': noShowCount,
      'totalHistoryRides': totalHistoryRides,
      'unreadNotifications': unreadNotifications,
      'pendingJoinRequestsCount': pendingJoinRequestsCount,
      'activeBackupMatchesCount': activeBackupMatchesCount,
      'hasDemoData': hasDemoData,
      'upcomingRides': upcomingRides.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentRides': recentRides.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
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

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    required int reliabilityScore,
    required _inqt5el0.ReliabilityStatus reliabilityStatus,
    int? rewardPoints,
    required int completedRides,
    required int upcomingRidesCount,
    required int cancelledRides,
    int? noShowCount,
    required int totalHistoryRides,
    required int unreadNotifications,
    int? pendingJoinRequestsCount,
    int? activeBackupMatchesCount,
    required bool hasDemoData,
    required List<_i4zwyplh.Ride> upcomingRides,
    required List<_i4zwyplh.Ride> recentRides,
    required List<_ia83440c.ReliabilityScoreLog> scoreHistory,
  }) : super._(
         fullName: fullName,
         email: email,
         phone: phone,
         role: role,
         reliabilityScore: reliabilityScore,
         reliabilityStatus: reliabilityStatus,
         rewardPoints: rewardPoints,
         completedRides: completedRides,
         upcomingRidesCount: upcomingRidesCount,
         cancelledRides: cancelledRides,
         noShowCount: noShowCount,
         totalHistoryRides: totalHistoryRides,
         unreadNotifications: unreadNotifications,
         pendingJoinRequestsCount: pendingJoinRequestsCount,
         activeBackupMatchesCount: activeBackupMatchesCount,
         hasDemoData: hasDemoData,
         upcomingRides: upcomingRides,
         recentRides: recentRides,
         scoreHistory: scoreHistory,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    int? reliabilityScore,
    _inqt5el0.ReliabilityStatus? reliabilityStatus,
    int? rewardPoints,
    int? completedRides,
    int? upcomingRidesCount,
    int? cancelledRides,
    int? noShowCount,
    int? totalHistoryRides,
    int? unreadNotifications,
    int? pendingJoinRequestsCount,
    int? activeBackupMatchesCount,
    bool? hasDemoData,
    List<_i4zwyplh.Ride>? upcomingRides,
    List<_i4zwyplh.Ride>? recentRides,
    List<_ia83440c.ReliabilityScoreLog>? scoreHistory,
  }) {
    return DashboardSummary(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      reliabilityStatus: reliabilityStatus ?? this.reliabilityStatus,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      completedRides: completedRides ?? this.completedRides,
      upcomingRidesCount: upcomingRidesCount ?? this.upcomingRidesCount,
      cancelledRides: cancelledRides ?? this.cancelledRides,
      noShowCount: noShowCount ?? this.noShowCount,
      totalHistoryRides: totalHistoryRides ?? this.totalHistoryRides,
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
      pendingJoinRequestsCount:
          pendingJoinRequestsCount ?? this.pendingJoinRequestsCount,
      activeBackupMatchesCount:
          activeBackupMatchesCount ?? this.activeBackupMatchesCount,
      hasDemoData: hasDemoData ?? this.hasDemoData,
      upcomingRides:
          upcomingRides ??
          this.upcomingRides.map((e0) => e0.copyWith()).toList(),
      recentRides:
          recentRides ?? this.recentRides.map((e0) => e0.copyWith()).toList(),
      scoreHistory:
          scoreHistory ?? this.scoreHistory.map((e0) => e0.copyWith()).toList(),
    );
  }
}
