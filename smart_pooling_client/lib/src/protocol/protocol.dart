/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:smart_pooling_client/src/protocol/rides/app_notification.dart'
    as _idulg4ef;
import 'package:smart_pooling_client/src/protocol/rides/ride.dart' as _i9hyatza;
import 'package:smart_pooling_client/src/protocol/trackshowx/ride_booking.dart'
    as _iq8trse2;
import 'package:smart_pooling_client/src/protocol/trackshowx/ride_join_request.dart'
    as _i1yr1pam;
import 'account/account_error_code.dart' as _ipzsvy9j;
import 'account/account_exception.dart' as _iq1w2r6r;
import 'account/user_account_profile.dart' as _i6uipk63;
import 'account/user_role.dart' as _iauzrbdq;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'rides/app_notification.dart' as _iew5qk7p;
import 'rides/dashboard_summary.dart' as _i4dnp7iu;
import 'rides/reliability_status.dart' as _ide07ta9;
import 'rides/ride.dart' as _ianvh4p4;
import 'rides/ride_exception.dart' as _ipuy3uwv;
import 'rides/ride_role.dart' as _i0hx9xxy;
import 'rides/ride_status.dart' as _iylr1vlx;
import 'rides/ride_vehicle_type.dart' as _iytdosuu;
import 'trackshowx/backup_match.dart' as _ivh0ugeg;
import 'trackshowx/backup_match_status.dart' as _i9uk2w39;
import 'trackshowx/backup_matching_overview.dart' as _in4zgq0g;
import 'trackshowx/booking_status.dart' as _i9mx9qsv;
import 'trackshowx/cancellation_type.dart' as _ip8ks4kk;
import 'trackshowx/group_fallback_ride.dart' as _i2hc8fji;
import 'trackshowx/join_request_status.dart' as _il45hq7q;
import 'trackshowx/jury_demo_state.dart' as _itm97d3c;
import 'trackshowx/profile_overview.dart' as _ile3bbue;
import 'trackshowx/reliability_score_log.dart' as _iu1u72f1;
import 'trackshowx/reward_milestone.dart' as _i09qe2nk;
import 'trackshowx/rewards_overview.dart' as _ihe7je05;
import 'trackshowx/ride_booking.dart' as _ixi723ey;
import 'trackshowx/ride_cancellation.dart' as _i7b5iq1w;
import 'trackshowx/ride_join_request.dart' as _iwo3jmrq;
import 'trackshowx/user_reward.dart' as _i39uf653;
export 'account/account_error_code.dart';
export 'account/account_exception.dart';
export 'account/user_account_profile.dart';
export 'account/user_role.dart';
export 'greetings/greeting.dart';
export 'rides/app_notification.dart';
export 'rides/dashboard_summary.dart';
export 'rides/reliability_status.dart';
export 'rides/ride.dart';
export 'rides/ride_exception.dart';
export 'rides/ride_role.dart';
export 'rides/ride_status.dart';
export 'rides/ride_vehicle_type.dart';
export 'trackshowx/backup_match.dart';
export 'trackshowx/backup_match_status.dart';
export 'trackshowx/backup_matching_overview.dart';
export 'trackshowx/booking_status.dart';
export 'trackshowx/cancellation_type.dart';
export 'trackshowx/group_fallback_ride.dart';
export 'trackshowx/join_request_status.dart';
export 'trackshowx/jury_demo_state.dart';
export 'trackshowx/profile_overview.dart';
export 'trackshowx/reliability_score_log.dart';
export 'trackshowx/reward_milestone.dart';
export 'trackshowx/rewards_overview.dart';
export 'trackshowx/ride_booking.dart';
export 'trackshowx/ride_cancellation.dart';
export 'trackshowx/ride_join_request.dart';
export 'trackshowx/user_reward.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ipzsvy9j.AccountErrorCode>,
          _isc.getType<_iq1w2r6r.AccountException>,
          _isc.getType<_i6uipk63.UserAccountProfile>,
          _isc.getType<_iauzrbdq.UserRole>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iew5qk7p.AppNotification>,
          _isc.getType<_i4dnp7iu.DashboardSummary>,
          _isc.getType<_ide07ta9.ReliabilityStatus>,
          _isc.getType<_ianvh4p4.Ride>,
          _isc.getType<_ipuy3uwv.RideException>,
          _isc.getType<_i0hx9xxy.RideRole>,
          _isc.getType<_iylr1vlx.RideStatus>,
          _isc.getType<_iytdosuu.RideVehicleType>,
          _isc.getType<_ivh0ugeg.BackupMatch>,
          _isc.getType<_i9uk2w39.BackupMatchStatus>,
          _isc.getType<_in4zgq0g.BackupMatchingOverview>,
          _isc.getType<_i9mx9qsv.BookingStatus>,
          _isc.getType<_ip8ks4kk.CancellationType>,
          _isc.getType<_i2hc8fji.GroupFallbackRide>,
          _isc.getType<_il45hq7q.JoinRequestStatus>,
          _isc.getType<_itm97d3c.JuryDemoState>,
          _isc.getType<_ile3bbue.ProfileOverview>,
          _isc.getType<_iu1u72f1.ReliabilityScoreLog>,
          _isc.getType<_i09qe2nk.RewardMilestone>,
          _isc.getType<_ihe7je05.RewardsOverview>,
          _isc.getType<_ixi723ey.RideBooking>,
          _isc.getType<_i7b5iq1w.RideCancellation>,
          _isc.getType<_iwo3jmrq.RideJoinRequest>,
          _isc.getType<_i39uf653.UserReward>,
          _isc.getType<_ipzsvy9j.AccountErrorCode?>,
          _isc.getType<_iq1w2r6r.AccountException?>,
          _isc.getType<_i6uipk63.UserAccountProfile?>,
          _isc.getType<_iauzrbdq.UserRole?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iew5qk7p.AppNotification?>,
          _isc.getType<_i4dnp7iu.DashboardSummary?>,
          _isc.getType<_ide07ta9.ReliabilityStatus?>,
          _isc.getType<_ianvh4p4.Ride?>,
          _isc.getType<_ipuy3uwv.RideException?>,
          _isc.getType<_i0hx9xxy.RideRole?>,
          _isc.getType<_iylr1vlx.RideStatus?>,
          _isc.getType<_iytdosuu.RideVehicleType?>,
          _isc.getType<_ivh0ugeg.BackupMatch?>,
          _isc.getType<_i9uk2w39.BackupMatchStatus?>,
          _isc.getType<_in4zgq0g.BackupMatchingOverview?>,
          _isc.getType<_i9mx9qsv.BookingStatus?>,
          _isc.getType<_ip8ks4kk.CancellationType?>,
          _isc.getType<_i2hc8fji.GroupFallbackRide?>,
          _isc.getType<_il45hq7q.JoinRequestStatus?>,
          _isc.getType<_itm97d3c.JuryDemoState?>,
          _isc.getType<_ile3bbue.ProfileOverview?>,
          _isc.getType<_iu1u72f1.ReliabilityScoreLog?>,
          _isc.getType<_i09qe2nk.RewardMilestone?>,
          _isc.getType<_ihe7je05.RewardsOverview?>,
          _isc.getType<_ixi723ey.RideBooking?>,
          _isc.getType<_i7b5iq1w.RideCancellation?>,
          _isc.getType<_iwo3jmrq.RideJoinRequest?>,
          _isc.getType<_i39uf653.UserReward?>,
          _isc.getType<List<_ianvh4p4.Ride>>,
          _isc.getType<List<_iu1u72f1.ReliabilityScoreLog>>,
          _isc.getType<List<_ivh0ugeg.BackupMatch>>,
          _isc.getType<List<_i2hc8fji.GroupFallbackRide>>,
          _isc.getType<List<_i39uf653.UserReward>>,
          _isc.getType<List<_i09qe2nk.RewardMilestone>>,
          _isc.getType<List<_idulg4ef.AppNotification>>,
          _isc.getType<List<_i9hyatza.Ride>>,
          _isc.getType<List<_i1yr1pam.RideJoinRequest>>,
          _isc.getType<List<_iq8trse2.RideBooking>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AccountErrorCode',
          'AccountException',
          'UserAccountProfile',
          'UserRole',
          'Greeting',
          'AppNotification',
          'DashboardSummary',
          'ReliabilityStatus',
          'Ride',
          'RideException',
          'RideRole',
          'RideStatus',
          'RideVehicleType',
          'BackupMatch',
          'BackupMatchStatus',
          'BackupMatchingOverview',
          'BookingStatus',
          'CancellationType',
          'GroupFallbackRide',
          'JoinRequestStatus',
          'JuryDemoState',
          'ProfileOverview',
          'ReliabilityScoreLog',
          'RewardMilestone',
          'RewardsOverview',
          'RideBooking',
          'RideCancellation',
          'RideJoinRequest',
          'UserReward',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipzsvy9j.AccountErrorCode) {
      return _ipzsvy9j.AccountErrorCode.fromJson(data) as T;
    }
    if (t == _iq1w2r6r.AccountException) {
      return _iq1w2r6r.AccountException.fromJson(data) as T;
    }
    if (t == _i6uipk63.UserAccountProfile) {
      return _i6uipk63.UserAccountProfile.fromJson(data) as T;
    }
    if (t == _iauzrbdq.UserRole) {
      return _iauzrbdq.UserRole.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iew5qk7p.AppNotification) {
      return _iew5qk7p.AppNotification.fromJson(data) as T;
    }
    if (t == _i4dnp7iu.DashboardSummary) {
      return _i4dnp7iu.DashboardSummary.fromJson(data) as T;
    }
    if (t == _ide07ta9.ReliabilityStatus) {
      return _ide07ta9.ReliabilityStatus.fromJson(data) as T;
    }
    if (t == _ianvh4p4.Ride) {
      return _ianvh4p4.Ride.fromJson(data) as T;
    }
    if (t == _ipuy3uwv.RideException) {
      return _ipuy3uwv.RideException.fromJson(data) as T;
    }
    if (t == _i0hx9xxy.RideRole) {
      return _i0hx9xxy.RideRole.fromJson(data) as T;
    }
    if (t == _iylr1vlx.RideStatus) {
      return _iylr1vlx.RideStatus.fromJson(data) as T;
    }
    if (t == _iytdosuu.RideVehicleType) {
      return _iytdosuu.RideVehicleType.fromJson(data) as T;
    }
    if (t == _ivh0ugeg.BackupMatch) {
      return _ivh0ugeg.BackupMatch.fromJson(data) as T;
    }
    if (t == _i9uk2w39.BackupMatchStatus) {
      return _i9uk2w39.BackupMatchStatus.fromJson(data) as T;
    }
    if (t == _in4zgq0g.BackupMatchingOverview) {
      return _in4zgq0g.BackupMatchingOverview.fromJson(data) as T;
    }
    if (t == _i9mx9qsv.BookingStatus) {
      return _i9mx9qsv.BookingStatus.fromJson(data) as T;
    }
    if (t == _ip8ks4kk.CancellationType) {
      return _ip8ks4kk.CancellationType.fromJson(data) as T;
    }
    if (t == _i2hc8fji.GroupFallbackRide) {
      return _i2hc8fji.GroupFallbackRide.fromJson(data) as T;
    }
    if (t == _il45hq7q.JoinRequestStatus) {
      return _il45hq7q.JoinRequestStatus.fromJson(data) as T;
    }
    if (t == _itm97d3c.JuryDemoState) {
      return _itm97d3c.JuryDemoState.fromJson(data) as T;
    }
    if (t == _ile3bbue.ProfileOverview) {
      return _ile3bbue.ProfileOverview.fromJson(data) as T;
    }
    if (t == _iu1u72f1.ReliabilityScoreLog) {
      return _iu1u72f1.ReliabilityScoreLog.fromJson(data) as T;
    }
    if (t == _i09qe2nk.RewardMilestone) {
      return _i09qe2nk.RewardMilestone.fromJson(data) as T;
    }
    if (t == _ihe7je05.RewardsOverview) {
      return _ihe7je05.RewardsOverview.fromJson(data) as T;
    }
    if (t == _ixi723ey.RideBooking) {
      return _ixi723ey.RideBooking.fromJson(data) as T;
    }
    if (t == _i7b5iq1w.RideCancellation) {
      return _i7b5iq1w.RideCancellation.fromJson(data) as T;
    }
    if (t == _iwo3jmrq.RideJoinRequest) {
      return _iwo3jmrq.RideJoinRequest.fromJson(data) as T;
    }
    if (t == _i39uf653.UserReward) {
      return _i39uf653.UserReward.fromJson(data) as T;
    }
    if (t == _isc.getType<_ipzsvy9j.AccountErrorCode?>()) {
      return (data != null ? _ipzsvy9j.AccountErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq1w2r6r.AccountException?>()) {
      return (data != null ? _iq1w2r6r.AccountException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6uipk63.UserAccountProfile?>()) {
      return (data != null ? _i6uipk63.UserAccountProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iauzrbdq.UserRole?>()) {
      return (data != null ? _iauzrbdq.UserRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iew5qk7p.AppNotification?>()) {
      return (data != null ? _iew5qk7p.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4dnp7iu.DashboardSummary?>()) {
      return (data != null ? _i4dnp7iu.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ide07ta9.ReliabilityStatus?>()) {
      return (data != null ? _ide07ta9.ReliabilityStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ianvh4p4.Ride?>()) {
      return (data != null ? _ianvh4p4.Ride.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipuy3uwv.RideException?>()) {
      return (data != null ? _ipuy3uwv.RideException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0hx9xxy.RideRole?>()) {
      return (data != null ? _i0hx9xxy.RideRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iylr1vlx.RideStatus?>()) {
      return (data != null ? _iylr1vlx.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iytdosuu.RideVehicleType?>()) {
      return (data != null ? _iytdosuu.RideVehicleType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivh0ugeg.BackupMatch?>()) {
      return (data != null ? _ivh0ugeg.BackupMatch.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9uk2w39.BackupMatchStatus?>()) {
      return (data != null ? _i9uk2w39.BackupMatchStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_in4zgq0g.BackupMatchingOverview?>()) {
      return (data != null
              ? _in4zgq0g.BackupMatchingOverview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9mx9qsv.BookingStatus?>()) {
      return (data != null ? _i9mx9qsv.BookingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip8ks4kk.CancellationType?>()) {
      return (data != null ? _ip8ks4kk.CancellationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2hc8fji.GroupFallbackRide?>()) {
      return (data != null ? _i2hc8fji.GroupFallbackRide.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il45hq7q.JoinRequestStatus?>()) {
      return (data != null ? _il45hq7q.JoinRequestStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itm97d3c.JuryDemoState?>()) {
      return (data != null ? _itm97d3c.JuryDemoState.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ile3bbue.ProfileOverview?>()) {
      return (data != null ? _ile3bbue.ProfileOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iu1u72f1.ReliabilityScoreLog?>()) {
      return (data != null
              ? _iu1u72f1.ReliabilityScoreLog.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i09qe2nk.RewardMilestone?>()) {
      return (data != null ? _i09qe2nk.RewardMilestone.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihe7je05.RewardsOverview?>()) {
      return (data != null ? _ihe7je05.RewardsOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixi723ey.RideBooking?>()) {
      return (data != null ? _ixi723ey.RideBooking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7b5iq1w.RideCancellation?>()) {
      return (data != null ? _i7b5iq1w.RideCancellation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwo3jmrq.RideJoinRequest?>()) {
      return (data != null ? _iwo3jmrq.RideJoinRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i39uf653.UserReward?>()) {
      return (data != null ? _i39uf653.UserReward.fromJson(data) : null) as T;
    }
    if (t == List<_ianvh4p4.Ride>) {
      return (data as List).map((e) => deserialize<_ianvh4p4.Ride>(e)).toList()
          as T;
    }
    if (t == List<_iu1u72f1.ReliabilityScoreLog>) {
      return (data as List)
              .map((e) => deserialize<_iu1u72f1.ReliabilityScoreLog>(e))
              .toList()
          as T;
    }
    if (t == List<_ivh0ugeg.BackupMatch>) {
      return (data as List)
              .map((e) => deserialize<_ivh0ugeg.BackupMatch>(e))
              .toList()
          as T;
    }
    if (t == List<_i2hc8fji.GroupFallbackRide>) {
      return (data as List)
              .map((e) => deserialize<_i2hc8fji.GroupFallbackRide>(e))
              .toList()
          as T;
    }
    if (t == List<_i39uf653.UserReward>) {
      return (data as List)
              .map((e) => deserialize<_i39uf653.UserReward>(e))
              .toList()
          as T;
    }
    if (t == List<_i09qe2nk.RewardMilestone>) {
      return (data as List)
              .map((e) => deserialize<_i09qe2nk.RewardMilestone>(e))
              .toList()
          as T;
    }
    if (t == List<_idulg4ef.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_idulg4ef.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i9hyatza.Ride>) {
      return (data as List).map((e) => deserialize<_i9hyatza.Ride>(e)).toList()
          as T;
    }
    if (t == List<_i1yr1pam.RideJoinRequest>) {
      return (data as List)
              .map((e) => deserialize<_i1yr1pam.RideJoinRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_iq8trse2.RideBooking>) {
      return (data as List)
              .map((e) => deserialize<_iq8trse2.RideBooking>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipzsvy9j.AccountErrorCode => 'AccountErrorCode',
      _iq1w2r6r.AccountException => 'AccountException',
      _i6uipk63.UserAccountProfile => 'UserAccountProfile',
      _iauzrbdq.UserRole => 'UserRole',
      _izw8z7ou.Greeting => 'Greeting',
      _iew5qk7p.AppNotification => 'AppNotification',
      _i4dnp7iu.DashboardSummary => 'DashboardSummary',
      _ide07ta9.ReliabilityStatus => 'ReliabilityStatus',
      _ianvh4p4.Ride => 'Ride',
      _ipuy3uwv.RideException => 'RideException',
      _i0hx9xxy.RideRole => 'RideRole',
      _iylr1vlx.RideStatus => 'RideStatus',
      _iytdosuu.RideVehicleType => 'RideVehicleType',
      _ivh0ugeg.BackupMatch => 'BackupMatch',
      _i9uk2w39.BackupMatchStatus => 'BackupMatchStatus',
      _in4zgq0g.BackupMatchingOverview => 'BackupMatchingOverview',
      _i9mx9qsv.BookingStatus => 'BookingStatus',
      _ip8ks4kk.CancellationType => 'CancellationType',
      _i2hc8fji.GroupFallbackRide => 'GroupFallbackRide',
      _il45hq7q.JoinRequestStatus => 'JoinRequestStatus',
      _itm97d3c.JuryDemoState => 'JuryDemoState',
      _ile3bbue.ProfileOverview => 'ProfileOverview',
      _iu1u72f1.ReliabilityScoreLog => 'ReliabilityScoreLog',
      _i09qe2nk.RewardMilestone => 'RewardMilestone',
      _ihe7je05.RewardsOverview => 'RewardsOverview',
      _ixi723ey.RideBooking => 'RideBooking',
      _i7b5iq1w.RideCancellation => 'RideCancellation',
      _iwo3jmrq.RideJoinRequest => 'RideJoinRequest',
      _i39uf653.UserReward => 'UserReward',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'smart_pooling.',
        '',
      );
    }

    switch (data) {
      case _ipzsvy9j.AccountErrorCode():
        return 'AccountErrorCode';
      case _iq1w2r6r.AccountException():
        return 'AccountException';
      case _i6uipk63.UserAccountProfile():
        return 'UserAccountProfile';
      case _iauzrbdq.UserRole():
        return 'UserRole';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iew5qk7p.AppNotification():
        return 'AppNotification';
      case _i4dnp7iu.DashboardSummary():
        return 'DashboardSummary';
      case _ide07ta9.ReliabilityStatus():
        return 'ReliabilityStatus';
      case _ianvh4p4.Ride():
        return 'Ride';
      case _ipuy3uwv.RideException():
        return 'RideException';
      case _i0hx9xxy.RideRole():
        return 'RideRole';
      case _iylr1vlx.RideStatus():
        return 'RideStatus';
      case _iytdosuu.RideVehicleType():
        return 'RideVehicleType';
      case _ivh0ugeg.BackupMatch():
        return 'BackupMatch';
      case _i9uk2w39.BackupMatchStatus():
        return 'BackupMatchStatus';
      case _in4zgq0g.BackupMatchingOverview():
        return 'BackupMatchingOverview';
      case _i9mx9qsv.BookingStatus():
        return 'BookingStatus';
      case _ip8ks4kk.CancellationType():
        return 'CancellationType';
      case _i2hc8fji.GroupFallbackRide():
        return 'GroupFallbackRide';
      case _il45hq7q.JoinRequestStatus():
        return 'JoinRequestStatus';
      case _itm97d3c.JuryDemoState():
        return 'JuryDemoState';
      case _ile3bbue.ProfileOverview():
        return 'ProfileOverview';
      case _iu1u72f1.ReliabilityScoreLog():
        return 'ReliabilityScoreLog';
      case _i09qe2nk.RewardMilestone():
        return 'RewardMilestone';
      case _ihe7je05.RewardsOverview():
        return 'RewardsOverview';
      case _ixi723ey.RideBooking():
        return 'RideBooking';
      case _i7b5iq1w.RideCancellation():
        return 'RideCancellation';
      case _iwo3jmrq.RideJoinRequest():
        return 'RideJoinRequest';
      case _i39uf653.UserReward():
        return 'UserReward';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccountErrorCode') {
      return deserialize<_ipzsvy9j.AccountErrorCode>(data['data']);
    }
    if (dataClassName == 'AccountException') {
      return deserialize<_iq1w2r6r.AccountException>(data['data']);
    }
    if (dataClassName == 'UserAccountProfile') {
      return deserialize<_i6uipk63.UserAccountProfile>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_iauzrbdq.UserRole>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_iew5qk7p.AppNotification>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_i4dnp7iu.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'ReliabilityStatus') {
      return deserialize<_ide07ta9.ReliabilityStatus>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_ianvh4p4.Ride>(data['data']);
    }
    if (dataClassName == 'RideException') {
      return deserialize<_ipuy3uwv.RideException>(data['data']);
    }
    if (dataClassName == 'RideRole') {
      return deserialize<_i0hx9xxy.RideRole>(data['data']);
    }
    if (dataClassName == 'RideStatus') {
      return deserialize<_iylr1vlx.RideStatus>(data['data']);
    }
    if (dataClassName == 'RideVehicleType') {
      return deserialize<_iytdosuu.RideVehicleType>(data['data']);
    }
    if (dataClassName == 'BackupMatch') {
      return deserialize<_ivh0ugeg.BackupMatch>(data['data']);
    }
    if (dataClassName == 'BackupMatchStatus') {
      return deserialize<_i9uk2w39.BackupMatchStatus>(data['data']);
    }
    if (dataClassName == 'BackupMatchingOverview') {
      return deserialize<_in4zgq0g.BackupMatchingOverview>(data['data']);
    }
    if (dataClassName == 'BookingStatus') {
      return deserialize<_i9mx9qsv.BookingStatus>(data['data']);
    }
    if (dataClassName == 'CancellationType') {
      return deserialize<_ip8ks4kk.CancellationType>(data['data']);
    }
    if (dataClassName == 'GroupFallbackRide') {
      return deserialize<_i2hc8fji.GroupFallbackRide>(data['data']);
    }
    if (dataClassName == 'JoinRequestStatus') {
      return deserialize<_il45hq7q.JoinRequestStatus>(data['data']);
    }
    if (dataClassName == 'JuryDemoState') {
      return deserialize<_itm97d3c.JuryDemoState>(data['data']);
    }
    if (dataClassName == 'ProfileOverview') {
      return deserialize<_ile3bbue.ProfileOverview>(data['data']);
    }
    if (dataClassName == 'ReliabilityScoreLog') {
      return deserialize<_iu1u72f1.ReliabilityScoreLog>(data['data']);
    }
    if (dataClassName == 'RewardMilestone') {
      return deserialize<_i09qe2nk.RewardMilestone>(data['data']);
    }
    if (dataClassName == 'RewardsOverview') {
      return deserialize<_ihe7je05.RewardsOverview>(data['data']);
    }
    if (dataClassName == 'RideBooking') {
      return deserialize<_ixi723ey.RideBooking>(data['data']);
    }
    if (dataClassName == 'RideCancellation') {
      return deserialize<_i7b5iq1w.RideCancellation>(data['data']);
    }
    if (dataClassName == 'RideJoinRequest') {
      return deserialize<_iwo3jmrq.RideJoinRequest>(data['data']);
    }
    if (dataClassName == 'UserReward') {
      return deserialize<_i39uf653.UserReward>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('smart_pooling', this);
    _iacc.Protocol().registerHostProtocol('smart_pooling', this);
  }

  @override
  String getModuleName() => 'smart_pooling';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
