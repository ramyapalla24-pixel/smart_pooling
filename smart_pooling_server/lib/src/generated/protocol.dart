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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:smart_pooling_server/src/generated/rides/app_notification.dart'
    as _irmnf43b;
import 'package:smart_pooling_server/src/generated/rides/ride.dart'
    as _ipag8mmc;
import 'package:smart_pooling_server/src/generated/trackshowx/ride_booking.dart'
    as _itvt3wvz;
import 'package:smart_pooling_server/src/generated/trackshowx/ride_join_request.dart'
    as _ib990do7;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ipzsvy9j.AccountErrorCode>,
          _is.getType<_iq1w2r6r.AccountException>,
          _is.getType<_i6uipk63.UserAccountProfile>,
          _is.getType<_iauzrbdq.UserRole>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iew5qk7p.AppNotification>,
          _is.getType<_i4dnp7iu.DashboardSummary>,
          _is.getType<_ide07ta9.ReliabilityStatus>,
          _is.getType<_ianvh4p4.Ride>,
          _is.getType<_ipuy3uwv.RideException>,
          _is.getType<_i0hx9xxy.RideRole>,
          _is.getType<_iylr1vlx.RideStatus>,
          _is.getType<_iytdosuu.RideVehicleType>,
          _is.getType<_ivh0ugeg.BackupMatch>,
          _is.getType<_i9uk2w39.BackupMatchStatus>,
          _is.getType<_in4zgq0g.BackupMatchingOverview>,
          _is.getType<_i9mx9qsv.BookingStatus>,
          _is.getType<_ip8ks4kk.CancellationType>,
          _is.getType<_i2hc8fji.GroupFallbackRide>,
          _is.getType<_il45hq7q.JoinRequestStatus>,
          _is.getType<_itm97d3c.JuryDemoState>,
          _is.getType<_ile3bbue.ProfileOverview>,
          _is.getType<_iu1u72f1.ReliabilityScoreLog>,
          _is.getType<_i09qe2nk.RewardMilestone>,
          _is.getType<_ihe7je05.RewardsOverview>,
          _is.getType<_ixi723ey.RideBooking>,
          _is.getType<_i7b5iq1w.RideCancellation>,
          _is.getType<_iwo3jmrq.RideJoinRequest>,
          _is.getType<_i39uf653.UserReward>,
          _is.getType<_ipzsvy9j.AccountErrorCode?>,
          _is.getType<_iq1w2r6r.AccountException?>,
          _is.getType<_i6uipk63.UserAccountProfile?>,
          _is.getType<_iauzrbdq.UserRole?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iew5qk7p.AppNotification?>,
          _is.getType<_i4dnp7iu.DashboardSummary?>,
          _is.getType<_ide07ta9.ReliabilityStatus?>,
          _is.getType<_ianvh4p4.Ride?>,
          _is.getType<_ipuy3uwv.RideException?>,
          _is.getType<_i0hx9xxy.RideRole?>,
          _is.getType<_iylr1vlx.RideStatus?>,
          _is.getType<_iytdosuu.RideVehicleType?>,
          _is.getType<_ivh0ugeg.BackupMatch?>,
          _is.getType<_i9uk2w39.BackupMatchStatus?>,
          _is.getType<_in4zgq0g.BackupMatchingOverview?>,
          _is.getType<_i9mx9qsv.BookingStatus?>,
          _is.getType<_ip8ks4kk.CancellationType?>,
          _is.getType<_i2hc8fji.GroupFallbackRide?>,
          _is.getType<_il45hq7q.JoinRequestStatus?>,
          _is.getType<_itm97d3c.JuryDemoState?>,
          _is.getType<_ile3bbue.ProfileOverview?>,
          _is.getType<_iu1u72f1.ReliabilityScoreLog?>,
          _is.getType<_i09qe2nk.RewardMilestone?>,
          _is.getType<_ihe7je05.RewardsOverview?>,
          _is.getType<_ixi723ey.RideBooking?>,
          _is.getType<_i7b5iq1w.RideCancellation?>,
          _is.getType<_iwo3jmrq.RideJoinRequest?>,
          _is.getType<_i39uf653.UserReward?>,
          _is.getType<List<_ianvh4p4.Ride>>,
          _is.getType<List<_iu1u72f1.ReliabilityScoreLog>>,
          _is.getType<List<_ivh0ugeg.BackupMatch>>,
          _is.getType<List<_i2hc8fji.GroupFallbackRide>>,
          _is.getType<List<_i39uf653.UserReward>>,
          _is.getType<List<_i09qe2nk.RewardMilestone>>,
          _is.getType<List<_irmnf43b.AppNotification>>,
          _is.getType<List<_ipag8mmc.Ride>>,
          _is.getType<List<_ib990do7.RideJoinRequest>>,
          _is.getType<List<_itvt3wvz.RideBooking>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_notification',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_notification_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_notification_auth_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'backup_match',
      dartName: 'BackupMatch',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'originalRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'candidateRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateDriverAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateDriverName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'candidateDriverPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideVehicleType',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleDetails',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'matchScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'routeMatchScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'timingMatchScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityWeightScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'timeDifferenceMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'matchReason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BackupMatchStatus',
          columnDefault: '\'suggested\'',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'backup_match_fk_0',
          columns: ['passengerAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'backup_match_passenger_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalRideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'backup_match_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'group_fallback_ride',
      dartName: 'GroupFallbackRide',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'originalRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ownerAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'pickupCorridor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destinationCorridor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'suggestedDriverName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'suggestedDriverPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'suggestedDriverReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideVehicleType',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleDetails',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleCapacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'memberCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'memberNamesCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BackupMatchStatus',
          columnDefault: '\'groupFallback\'',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'group_fallback_ride_fk_0',
          columns: ['ownerAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'group_fallback_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalRideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reliability_score_log',
      dartName: 'ReliabilityScoreLog',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scoreDelta',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'newScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reliability_score_log_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reliability_log_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride',
      dartName: 'Ride',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideVehicleType',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideRole',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideStatus',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'partnerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'partnerPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'seatsAvailable',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'totalSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleDetails',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'driverReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedFare',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_auth_user_scheduled_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scheduledAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_auth_user_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_booking',
      dartName: 'RideBooking',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'driverAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'passengerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideVehicleType',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleDetails',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'seatsBooked',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BookingStatus',
          columnDefault: '\'confirmed\'',
        ),
        _isp.ColumnDefinition(
          name: 'driverReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'passengerReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_booking_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_booking_fk_1',
          columns: ['passengerAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_booking_fk_2',
          columns: ['driverAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_booking_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerAuthUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_booking_passenger_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_booking_driver_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_cancellation',
      dartName: 'RideCancellation',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'bookingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledByRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
        ),
        _isp.ColumnDefinition(
          name: 'cancellationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CancellationType',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hoursBeforeRide',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'scoreDelta',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'backupTriggered',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_cancellation_fk_0',
          columns: ['cancelledByAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_cancellation_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cancelledByAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_cancellation_ride_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_join_request',
      dartName: 'RideJoinRequest',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'driverAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'passengerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passengerPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'passengerReliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'seatsRequested',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:JoinRequestStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_join_request_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_join_request_fk_1',
          columns: ['passengerAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_join_request_fk_2',
          columns: ['driverAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_join_req_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerAuthUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_join_req_driver_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_account_profile',
      dartName: 'UserAccountProfile',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
          columnDefault: '\'passenger\'',
        ),
        _isp.ColumnDefinition(
          name: 'photoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'completedRidesCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledRidesCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'noShowCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'rewardPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_account_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_account_profile_auth_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_account_profile_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_reward',
      dartName: 'UserReward',
      schema: 'public',
      module: 'smart_pooling',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'badgeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'earnedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_reward_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_reward_unique_badge_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'badgeKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ipzsvy9j.AccountErrorCode?>()) {
      return (data != null ? _ipzsvy9j.AccountErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq1w2r6r.AccountException?>()) {
      return (data != null ? _iq1w2r6r.AccountException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6uipk63.UserAccountProfile?>()) {
      return (data != null ? _i6uipk63.UserAccountProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iauzrbdq.UserRole?>()) {
      return (data != null ? _iauzrbdq.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iew5qk7p.AppNotification?>()) {
      return (data != null ? _iew5qk7p.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4dnp7iu.DashboardSummary?>()) {
      return (data != null ? _i4dnp7iu.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ide07ta9.ReliabilityStatus?>()) {
      return (data != null ? _ide07ta9.ReliabilityStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ianvh4p4.Ride?>()) {
      return (data != null ? _ianvh4p4.Ride.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipuy3uwv.RideException?>()) {
      return (data != null ? _ipuy3uwv.RideException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0hx9xxy.RideRole?>()) {
      return (data != null ? _i0hx9xxy.RideRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iylr1vlx.RideStatus?>()) {
      return (data != null ? _iylr1vlx.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iytdosuu.RideVehicleType?>()) {
      return (data != null ? _iytdosuu.RideVehicleType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivh0ugeg.BackupMatch?>()) {
      return (data != null ? _ivh0ugeg.BackupMatch.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9uk2w39.BackupMatchStatus?>()) {
      return (data != null ? _i9uk2w39.BackupMatchStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in4zgq0g.BackupMatchingOverview?>()) {
      return (data != null
              ? _in4zgq0g.BackupMatchingOverview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9mx9qsv.BookingStatus?>()) {
      return (data != null ? _i9mx9qsv.BookingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip8ks4kk.CancellationType?>()) {
      return (data != null ? _ip8ks4kk.CancellationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2hc8fji.GroupFallbackRide?>()) {
      return (data != null ? _i2hc8fji.GroupFallbackRide.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il45hq7q.JoinRequestStatus?>()) {
      return (data != null ? _il45hq7q.JoinRequestStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itm97d3c.JuryDemoState?>()) {
      return (data != null ? _itm97d3c.JuryDemoState.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ile3bbue.ProfileOverview?>()) {
      return (data != null ? _ile3bbue.ProfileOverview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iu1u72f1.ReliabilityScoreLog?>()) {
      return (data != null
              ? _iu1u72f1.ReliabilityScoreLog.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i09qe2nk.RewardMilestone?>()) {
      return (data != null ? _i09qe2nk.RewardMilestone.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihe7je05.RewardsOverview?>()) {
      return (data != null ? _ihe7je05.RewardsOverview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixi723ey.RideBooking?>()) {
      return (data != null ? _ixi723ey.RideBooking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7b5iq1w.RideCancellation?>()) {
      return (data != null ? _i7b5iq1w.RideCancellation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwo3jmrq.RideJoinRequest?>()) {
      return (data != null ? _iwo3jmrq.RideJoinRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i39uf653.UserReward?>()) {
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
    if (t == List<_irmnf43b.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_irmnf43b.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_ipag8mmc.Ride>) {
      return (data as List).map((e) => deserialize<_ipag8mmc.Ride>(e)).toList()
          as T;
    }
    if (t == List<_ib990do7.RideJoinRequest>) {
      return (data as List)
              .map((e) => deserialize<_ib990do7.RideJoinRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_itvt3wvz.RideBooking>) {
      return (data as List)
              .map((e) => deserialize<_itvt3wvz.RideBooking>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('smart_pooling', this);
    _iacs.Protocol().registerHostProtocol('smart_pooling', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i6uipk63.UserAccountProfile:
        return _i6uipk63.UserAccountProfile.t;
      case _iew5qk7p.AppNotification:
        return _iew5qk7p.AppNotification.t;
      case _ianvh4p4.Ride:
        return _ianvh4p4.Ride.t;
      case _ivh0ugeg.BackupMatch:
        return _ivh0ugeg.BackupMatch.t;
      case _i2hc8fji.GroupFallbackRide:
        return _i2hc8fji.GroupFallbackRide.t;
      case _iu1u72f1.ReliabilityScoreLog:
        return _iu1u72f1.ReliabilityScoreLog.t;
      case _ixi723ey.RideBooking:
        return _ixi723ey.RideBooking.t;
      case _i7b5iq1w.RideCancellation:
        return _i7b5iq1w.RideCancellation.t;
      case _iwo3jmrq.RideJoinRequest:
        return _iwo3jmrq.RideJoinRequest.t;
      case _i39uf653.UserReward:
        return _i39uf653.UserReward.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
