/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:smart_pooling_server/src/generated/protocol.dart' as _i5qhe1rr;
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;
import '../trackshowx/backup_match_status.dart' as _i2xr38s2;

abstract class BackupMatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    int? candidateRideId,
    _is.UuidValue? candidateDriverAuthUserId,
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
      passengerAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['passengerAuthUserId'],
      ),
      passengerAuthUser: jsonSerialization['passengerAuthUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['passengerAuthUser'],
            ),
      candidateRideId: jsonSerialization['candidateRideId'] as int?,
      candidateDriverAuthUserId:
          jsonSerialization['candidateDriverAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['candidateDriverAuthUserId'],
            ),
      candidateDriverName: jsonSerialization['candidateDriverName'] as String,
      candidateDriverPhone:
          jsonSerialization['candidateDriverPhone'] as String?,
      candidateReliabilityScore:
          jsonSerialization['candidateReliabilityScore'] as int,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _is.DateTimeJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = BackupMatchTable();

  static const db = BackupMatchRepository._();

  @override
  int? id;

  int originalRideId;

  _is.UuidValue passengerAuthUserId;

  _iacs.AuthUser? passengerAuthUser;

  int? candidateRideId;

  _is.UuidValue? candidateDriverAuthUserId;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BackupMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BackupMatch copyWith({
    int? id,
    int? originalRideId,
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedBackupMatch$passengerAuthUser(),
    int? candidateRideId,
    _is.UuidValue? candidateDriverAuthUserId = const _is.$UndefinedUuidValue(),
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

  static BackupMatchInclude include({
    _iacs.AuthUserInclude? passengerAuthUser,
  }) {
    return BackupMatchInclude._(passengerAuthUser: passengerAuthUser);
  }

  static BackupMatchIncludeList includeList({
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    BackupMatchInclude? include,
  }) {
    return BackupMatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedBackupMatch$passengerAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedBackupMatch$passengerAuthUser();
}

class _BackupMatchImpl extends BackupMatch {
  _BackupMatchImpl({
    int? id,
    required int originalRideId,
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    int? candidateRideId,
    _is.UuidValue? candidateDriverAuthUserId,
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
  @_is.useResult
  @override
  BackupMatch copyWith({
    Object? id = _Undefined,
    int? originalRideId,
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedBackupMatch$passengerAuthUser(),
    Object? candidateRideId = _Undefined,
    _is.UuidValue? candidateDriverAuthUserId = const _is.$UndefinedUuidValue(),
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
      passengerAuthUser: passengerAuthUser is _is.UndefinedSentinel
          ? this.passengerAuthUser?.copyWith()
          : passengerAuthUser,
      candidateRideId: candidateRideId is int?
          ? candidateRideId
          : this.candidateRideId,
      candidateDriverAuthUserId:
          candidateDriverAuthUserId is _is.UndefinedSentinel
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

class BackupMatchUpdateTable extends _is.UpdateTable<BackupMatchTable> {
  BackupMatchUpdateTable(super.table);

  _is.ColumnValue<int, int> originalRideId(int value) => _is.ColumnValue(
    table.originalRideId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> passengerAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.passengerAuthUserId,
    value,
  );

  _is.ColumnValue<int, int> candidateRideId(int? value) => _is.ColumnValue(
    table.candidateRideId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> candidateDriverAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.candidateDriverAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> candidateDriverName(String value) =>
      _is.ColumnValue(
        table.candidateDriverName,
        value,
      );

  _is.ColumnValue<String, String> candidateDriverPhone(String? value) =>
      _is.ColumnValue(
        table.candidateDriverPhone,
        value,
      );

  _is.ColumnValue<int, int> candidateReliabilityScore(int value) =>
      _is.ColumnValue(
        table.candidateReliabilityScore,
        value,
      );

  _is.ColumnValue<String, String> pickupLocation(String value) =>
      _is.ColumnValue(
        table.pickupLocation,
        value,
      );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scheduledAt(DateTime value) =>
      _is.ColumnValue(
        table.scheduledAt,
        value,
      );

  _is.ColumnValue<_ir0tyr9s.RideVehicleType, _ir0tyr9s.RideVehicleType>
  vehicleType(_ir0tyr9s.RideVehicleType value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<String, String> vehicleDetails(String? value) =>
      _is.ColumnValue(
        table.vehicleDetails,
        value,
      );

  _is.ColumnValue<int, int> availableSeats(int value) => _is.ColumnValue(
    table.availableSeats,
    value,
  );

  _is.ColumnValue<int, int> matchScore(int value) => _is.ColumnValue(
    table.matchScore,
    value,
  );

  _is.ColumnValue<int, int> routeMatchScore(int value) => _is.ColumnValue(
    table.routeMatchScore,
    value,
  );

  _is.ColumnValue<int, int> timingMatchScore(int value) => _is.ColumnValue(
    table.timingMatchScore,
    value,
  );

  _is.ColumnValue<int, int> reliabilityWeightScore(int value) =>
      _is.ColumnValue(
        table.reliabilityWeightScore,
        value,
      );

  _is.ColumnValue<int, int> timeDifferenceMinutes(int value) => _is.ColumnValue(
    table.timeDifferenceMinutes,
    value,
  );

  _is.ColumnValue<String, String> matchReason(String value) => _is.ColumnValue(
    table.matchReason,
    value,
  );

  _is.ColumnValue<_i2xr38s2.BackupMatchStatus, _i2xr38s2.BackupMatchStatus>
  status(_i2xr38s2.BackupMatchStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> isDemoData(bool value) => _is.ColumnValue(
    table.isDemoData,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class BackupMatchTable extends _is.Table<int?> {
  BackupMatchTable({super.tableRelation}) : super(tableName: 'backup_match') {
    updateTable = BackupMatchUpdateTable(this);
    originalRideId = _is.ColumnInt(
      'originalRideId',
      this,
    );
    passengerAuthUserId = _is.ColumnUuid(
      'passengerAuthUserId',
      this,
    );
    candidateRideId = _is.ColumnInt(
      'candidateRideId',
      this,
    );
    candidateDriverAuthUserId = _is.ColumnUuid(
      'candidateDriverAuthUserId',
      this,
    );
    candidateDriverName = _is.ColumnString(
      'candidateDriverName',
      this,
    );
    candidateDriverPhone = _is.ColumnString(
      'candidateDriverPhone',
      this,
    );
    candidateReliabilityScore = _is.ColumnInt(
      'candidateReliabilityScore',
      this,
    );
    pickupLocation = _is.ColumnString(
      'pickupLocation',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    vehicleType = _is.ColumnEnum(
      'vehicleType',
      this,
      _is.EnumSerialization.byName,
    );
    vehicleDetails = _is.ColumnString(
      'vehicleDetails',
      this,
    );
    availableSeats = _is.ColumnInt(
      'availableSeats',
      this,
    );
    matchScore = _is.ColumnInt(
      'matchScore',
      this,
    );
    routeMatchScore = _is.ColumnInt(
      'routeMatchScore',
      this,
    );
    timingMatchScore = _is.ColumnInt(
      'timingMatchScore',
      this,
    );
    reliabilityWeightScore = _is.ColumnInt(
      'reliabilityWeightScore',
      this,
    );
    timeDifferenceMinutes = _is.ColumnInt(
      'timeDifferenceMinutes',
      this,
    );
    matchReason = _is.ColumnString(
      'matchReason',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isDemoData = _is.ColumnBool(
      'isDemoData',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final BackupMatchUpdateTable updateTable;

  late final _is.ColumnInt originalRideId;

  late final _is.ColumnUuid passengerAuthUserId;

  _iacs.AuthUserTable? _passengerAuthUser;

  late final _is.ColumnInt candidateRideId;

  late final _is.ColumnUuid candidateDriverAuthUserId;

  late final _is.ColumnString candidateDriverName;

  late final _is.ColumnString candidateDriverPhone;

  late final _is.ColumnInt candidateReliabilityScore;

  late final _is.ColumnString pickupLocation;

  late final _is.ColumnString destination;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnEnum<_ir0tyr9s.RideVehicleType> vehicleType;

  late final _is.ColumnString vehicleDetails;

  late final _is.ColumnInt availableSeats;

  late final _is.ColumnInt matchScore;

  late final _is.ColumnInt routeMatchScore;

  late final _is.ColumnInt timingMatchScore;

  late final _is.ColumnInt reliabilityWeightScore;

  late final _is.ColumnInt timeDifferenceMinutes;

  late final _is.ColumnString matchReason;

  late final _is.ColumnEnum<_i2xr38s2.BackupMatchStatus> status;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get passengerAuthUser {
    if (_passengerAuthUser != null) return _passengerAuthUser!;
    _passengerAuthUser = _is.createRelationTable(
      relationFieldName: 'passengerAuthUser',
      field: BackupMatch.t.passengerAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _passengerAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    originalRideId,
    passengerAuthUserId,
    candidateRideId,
    candidateDriverAuthUserId,
    candidateDriverName,
    candidateDriverPhone,
    candidateReliabilityScore,
    pickupLocation,
    destination,
    scheduledAt,
    vehicleType,
    vehicleDetails,
    availableSeats,
    matchScore,
    routeMatchScore,
    timingMatchScore,
    reliabilityWeightScore,
    timeDifferenceMinutes,
    matchReason,
    status,
    isDemoData,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'passengerAuthUser') {
      return passengerAuthUser;
    }
    return null;
  }
}

class BackupMatchInclude extends _is.IncludeObject {
  BackupMatchInclude._({_iacs.AuthUserInclude? passengerAuthUser}) {
    _passengerAuthUser = passengerAuthUser;
  }

  _iacs.AuthUserInclude? _passengerAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'passengerAuthUser': _passengerAuthUser,
  };

  @override
  _is.Table<int?> get table => BackupMatch.t;
}

class BackupMatchIncludeList extends _is.IncludeList {
  BackupMatchIncludeList._({
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BackupMatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BackupMatch.t;
}

class BackupMatchRepository {
  const BackupMatchRepository._();

  final attachRow = const BackupMatchAttachRowRepository._();

  /// Returns a list of [BackupMatch]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<BackupMatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    _is.Transaction? transaction,
    BackupMatchInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BackupMatch>(
      where: where?.call(BackupMatch.t),
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BackupMatch]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `BackupMatch.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<BackupMatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    BackupMatchInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BackupMatch>(
      where: where?.call(BackupMatch.t),
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BackupMatch] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<BackupMatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    int? offset,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    _is.Transaction? transaction,
    BackupMatchInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BackupMatch>(
      where: where?.call(BackupMatch.t),
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BackupMatch] by its [id] or null if no such row exists.
  Future<BackupMatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    BackupMatchInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BackupMatch>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BackupMatch]s in the list and returns the inserted rows.
  ///
  /// The returned [BackupMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> insert(
    _is.DatabaseSession session,
    List<BackupMatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BackupMatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BackupMatch] and returns the inserted row.
  ///
  /// The returned [BackupMatch] will have its `id` field set.
  Future<BackupMatch> insertRow(
    _is.DatabaseSession session,
    BackupMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BackupMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BackupMatch]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [BackupMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> upsert(
    _is.DatabaseSession session,
    List<BackupMatch> rows, {
    required _is.ColumnSelections<BackupMatchTable> conflictColumns,
    _is.ColumnSelections<BackupMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<BackupMatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BackupMatch>(
      rows,
      conflictColumns: conflictColumns(BackupMatch.t),
      updateColumns: updateColumns?.call(BackupMatch.t),
      updateWhere: updateWhere?.call(BackupMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BackupMatch] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [BackupMatch] will have its `id` field set.
  Future<BackupMatch?> upsertRow(
    _is.DatabaseSession session,
    BackupMatch row, {
    required _is.ColumnSelections<BackupMatchTable> conflictColumns,
    _is.ColumnSelections<BackupMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<BackupMatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BackupMatch>(
      row,
      conflictColumns: conflictColumns(BackupMatch.t),
      updateColumns: updateColumns?.call(BackupMatch.t),
      updateWhere: updateWhere?.call(BackupMatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [BackupMatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> update(
    _is.DatabaseSession session,
    List<BackupMatch> rows, {
    _is.ColumnSelections<BackupMatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BackupMatch>(
      rows,
      columns: columns?.call(BackupMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BackupMatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BackupMatch> updateRow(
    _is.DatabaseSession session,
    BackupMatch row, {
    _is.ColumnSelections<BackupMatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BackupMatch>(
      row,
      columns: columns?.call(BackupMatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BackupMatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BackupMatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BackupMatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BackupMatch>(
      id,
      columnValues: columnValues(BackupMatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BackupMatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BackupMatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BackupMatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BackupMatch>(
      columnValues: columnValues(BackupMatch.t.updateTable),
      where: where(BackupMatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BackupMatch]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> delete(
    _is.DatabaseSession session,
    List<BackupMatch> rows, {
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BackupMatch>(
      rows,
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BackupMatch].
  Future<BackupMatch> deleteRow(
    _is.DatabaseSession session,
    BackupMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BackupMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupMatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackupMatchTable> where,
    _is.OrderByBuilder<BackupMatchTable>? orderBy,
    _is.OrderByListBuilder<BackupMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BackupMatch>(
      where: where(BackupMatch.t),
      orderBy: orderBy?.call(BackupMatch.t),
      orderByList: orderByList?.call(BackupMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupMatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BackupMatch>(
      where: where?.call(BackupMatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BackupMatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackupMatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BackupMatch>(
      where: where(BackupMatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class BackupMatchAttachRowRepository {
  const BackupMatchAttachRowRepository._();

  /// Creates a relation between the given [BackupMatch] and [AuthUser]
  /// by setting the [BackupMatch]'s foreign key `passengerAuthUserId` to refer to the [AuthUser].
  Future<void> passengerAuthUser(
    _is.DatabaseSession session,
    BackupMatch backupMatch,
    _iacs.AuthUser passengerAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (backupMatch.id == null) {
      throw ArgumentError.notNull('backupMatch.id');
    }
    if (passengerAuthUser.id == null) {
      throw ArgumentError.notNull('passengerAuthUser.id');
    }

    var $backupMatch = backupMatch.copyWith(
      passengerAuthUserId: passengerAuthUser.id,
    );
    await session.db.updateRow<BackupMatch>(
      $backupMatch,
      columns: [BackupMatch.t.passengerAuthUserId],
      transaction: transaction,
    );
  }
}
