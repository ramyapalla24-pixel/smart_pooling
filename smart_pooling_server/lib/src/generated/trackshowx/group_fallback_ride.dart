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

abstract class GroupFallbackRide
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue ownerAuthUserId,
    _iacs.AuthUser? ownerAuthUser,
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
      ownerAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerAuthUserId'],
      ),
      ownerAuthUser: jsonSerialization['ownerAuthUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['ownerAuthUser'],
            ),
      pickupCorridor: jsonSerialization['pickupCorridor'] as String,
      destinationCorridor: jsonSerialization['destinationCorridor'] as String,
      scheduledAt: _is.DateTimeJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = GroupFallbackRideTable();

  static const db = GroupFallbackRideRepository._();

  @override
  int? id;

  int originalRideId;

  _is.UuidValue ownerAuthUserId;

  _iacs.AuthUser? ownerAuthUser;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GroupFallbackRide]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GroupFallbackRide copyWith({
    int? id,
    int? originalRideId,
    _is.UuidValue? ownerAuthUserId,
    _iacs.AuthUser? ownerAuthUser =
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

  static GroupFallbackRideInclude include({
    _iacs.AuthUserInclude? ownerAuthUser,
  }) {
    return GroupFallbackRideInclude._(ownerAuthUser: ownerAuthUser);
  }

  static GroupFallbackRideIncludeList includeList({
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    GroupFallbackRideInclude? include,
  }) {
    return GroupFallbackRideIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedGroupFallbackRide$ownerAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedGroupFallbackRide$ownerAuthUser();
}

class _GroupFallbackRideImpl extends GroupFallbackRide {
  _GroupFallbackRideImpl({
    int? id,
    required int originalRideId,
    required _is.UuidValue ownerAuthUserId,
    _iacs.AuthUser? ownerAuthUser,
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
  @_is.useResult
  @override
  GroupFallbackRide copyWith({
    Object? id = _Undefined,
    int? originalRideId,
    _is.UuidValue? ownerAuthUserId,
    _iacs.AuthUser? ownerAuthUser =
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
      ownerAuthUser: ownerAuthUser is _is.UndefinedSentinel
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

class GroupFallbackRideUpdateTable
    extends _is.UpdateTable<GroupFallbackRideTable> {
  GroupFallbackRideUpdateTable(super.table);

  _is.ColumnValue<int, int> originalRideId(int value) => _is.ColumnValue(
    table.originalRideId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.ownerAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> pickupCorridor(String value) =>
      _is.ColumnValue(
        table.pickupCorridor,
        value,
      );

  _is.ColumnValue<String, String> destinationCorridor(String value) =>
      _is.ColumnValue(
        table.destinationCorridor,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> scheduledAt(DateTime value) =>
      _is.ColumnValue(
        table.scheduledAt,
        value,
      );

  _is.ColumnValue<String, String> suggestedDriverName(String value) =>
      _is.ColumnValue(
        table.suggestedDriverName,
        value,
      );

  _is.ColumnValue<String, String> suggestedDriverPhone(String? value) =>
      _is.ColumnValue(
        table.suggestedDriverPhone,
        value,
      );

  _is.ColumnValue<int, int> suggestedDriverReliabilityScore(int value) =>
      _is.ColumnValue(
        table.suggestedDriverReliabilityScore,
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

  _is.ColumnValue<int, int> vehicleCapacity(int value) => _is.ColumnValue(
    table.vehicleCapacity,
    value,
  );

  _is.ColumnValue<int, int> memberCount(int value) => _is.ColumnValue(
    table.memberCount,
    value,
  );

  _is.ColumnValue<String, String> memberNamesCsv(String value) =>
      _is.ColumnValue(
        table.memberNamesCsv,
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

class GroupFallbackRideTable extends _is.Table<int?> {
  GroupFallbackRideTable({super.tableRelation})
    : super(tableName: 'group_fallback_ride') {
    updateTable = GroupFallbackRideUpdateTable(this);
    originalRideId = _is.ColumnInt(
      'originalRideId',
      this,
    );
    ownerAuthUserId = _is.ColumnUuid(
      'ownerAuthUserId',
      this,
    );
    pickupCorridor = _is.ColumnString(
      'pickupCorridor',
      this,
    );
    destinationCorridor = _is.ColumnString(
      'destinationCorridor',
      this,
    );
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    suggestedDriverName = _is.ColumnString(
      'suggestedDriverName',
      this,
    );
    suggestedDriverPhone = _is.ColumnString(
      'suggestedDriverPhone',
      this,
    );
    suggestedDriverReliabilityScore = _is.ColumnInt(
      'suggestedDriverReliabilityScore',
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
    vehicleCapacity = _is.ColumnInt(
      'vehicleCapacity',
      this,
    );
    memberCount = _is.ColumnInt(
      'memberCount',
      this,
    );
    memberNamesCsv = _is.ColumnString(
      'memberNamesCsv',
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

  late final GroupFallbackRideUpdateTable updateTable;

  late final _is.ColumnInt originalRideId;

  late final _is.ColumnUuid ownerAuthUserId;

  _iacs.AuthUserTable? _ownerAuthUser;

  late final _is.ColumnString pickupCorridor;

  late final _is.ColumnString destinationCorridor;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnString suggestedDriverName;

  late final _is.ColumnString suggestedDriverPhone;

  late final _is.ColumnInt suggestedDriverReliabilityScore;

  late final _is.ColumnEnum<_ir0tyr9s.RideVehicleType> vehicleType;

  late final _is.ColumnString vehicleDetails;

  late final _is.ColumnInt vehicleCapacity;

  late final _is.ColumnInt memberCount;

  late final _is.ColumnString memberNamesCsv;

  late final _is.ColumnEnum<_i2xr38s2.BackupMatchStatus> status;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get ownerAuthUser {
    if (_ownerAuthUser != null) return _ownerAuthUser!;
    _ownerAuthUser = _is.createRelationTable(
      relationFieldName: 'ownerAuthUser',
      field: GroupFallbackRide.t.ownerAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _ownerAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    originalRideId,
    ownerAuthUserId,
    pickupCorridor,
    destinationCorridor,
    scheduledAt,
    suggestedDriverName,
    suggestedDriverPhone,
    suggestedDriverReliabilityScore,
    vehicleType,
    vehicleDetails,
    vehicleCapacity,
    memberCount,
    memberNamesCsv,
    status,
    isDemoData,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'ownerAuthUser') {
      return ownerAuthUser;
    }
    return null;
  }
}

class GroupFallbackRideInclude extends _is.IncludeObject {
  GroupFallbackRideInclude._({_iacs.AuthUserInclude? ownerAuthUser}) {
    _ownerAuthUser = ownerAuthUser;
  }

  _iacs.AuthUserInclude? _ownerAuthUser;

  @override
  Map<String, _is.Include?> get includes => {'ownerAuthUser': _ownerAuthUser};

  @override
  _is.Table<int?> get table => GroupFallbackRide.t;
}

class GroupFallbackRideIncludeList extends _is.IncludeList {
  GroupFallbackRideIncludeList._({
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GroupFallbackRide.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GroupFallbackRide.t;
}

class GroupFallbackRideRepository {
  const GroupFallbackRideRepository._();

  final attachRow = const GroupFallbackRideAttachRowRepository._();

  /// Returns a list of [GroupFallbackRide]s matching the given query parameters.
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
  Future<List<GroupFallbackRide>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    _is.Transaction? transaction,
    GroupFallbackRideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GroupFallbackRide>(
      where: where?.call(GroupFallbackRide.t),
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GroupFallbackRide]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GroupFallbackRide.t`.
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
  _ida.Stream<List<GroupFallbackRide>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    GroupFallbackRideInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GroupFallbackRide>(
      where: where?.call(GroupFallbackRide.t),
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GroupFallbackRide] matching the given query parameters.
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
  Future<GroupFallbackRide?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    int? offset,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    _is.Transaction? transaction,
    GroupFallbackRideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GroupFallbackRide>(
      where: where?.call(GroupFallbackRide.t),
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GroupFallbackRide] by its [id] or null if no such row exists.
  Future<GroupFallbackRide?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    GroupFallbackRideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GroupFallbackRide>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GroupFallbackRide]s in the list and returns the inserted rows.
  ///
  /// The returned [GroupFallbackRide]s will have their `id` fields set.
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
  Future<List<GroupFallbackRide>> insert(
    _is.DatabaseSession session,
    List<GroupFallbackRide> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GroupFallbackRide>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GroupFallbackRide] and returns the inserted row.
  ///
  /// The returned [GroupFallbackRide] will have its `id` field set.
  Future<GroupFallbackRide> insertRow(
    _is.DatabaseSession session,
    GroupFallbackRide row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GroupFallbackRide>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GroupFallbackRide]s in the list and returns the resulting rows.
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
  /// The returned [GroupFallbackRide]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupFallbackRide>> upsert(
    _is.DatabaseSession session,
    List<GroupFallbackRide> rows, {
    required _is.ColumnSelections<GroupFallbackRideTable> conflictColumns,
    _is.ColumnSelections<GroupFallbackRideTable>? updateColumns,
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GroupFallbackRide>(
      rows,
      conflictColumns: conflictColumns(GroupFallbackRide.t),
      updateColumns: updateColumns?.call(GroupFallbackRide.t),
      updateWhere: updateWhere?.call(GroupFallbackRide.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GroupFallbackRide] and returns the resulting row.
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
  /// The returned [GroupFallbackRide] will have its `id` field set.
  Future<GroupFallbackRide?> upsertRow(
    _is.DatabaseSession session,
    GroupFallbackRide row, {
    required _is.ColumnSelections<GroupFallbackRideTable> conflictColumns,
    _is.ColumnSelections<GroupFallbackRideTable>? updateColumns,
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GroupFallbackRide>(
      row,
      conflictColumns: conflictColumns(GroupFallbackRide.t),
      updateColumns: updateColumns?.call(GroupFallbackRide.t),
      updateWhere: updateWhere?.call(GroupFallbackRide.t),
      transaction: transaction,
    );
  }

  /// Updates all [GroupFallbackRide]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupFallbackRide>> update(
    _is.DatabaseSession session,
    List<GroupFallbackRide> rows, {
    _is.ColumnSelections<GroupFallbackRideTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GroupFallbackRide>(
      rows,
      columns: columns?.call(GroupFallbackRide.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GroupFallbackRide]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GroupFallbackRide> updateRow(
    _is.DatabaseSession session,
    GroupFallbackRide row, {
    _is.ColumnSelections<GroupFallbackRideTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GroupFallbackRide>(
      row,
      columns: columns?.call(GroupFallbackRide.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GroupFallbackRide] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GroupFallbackRide?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GroupFallbackRideUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GroupFallbackRide>(
      id,
      columnValues: columnValues(GroupFallbackRide.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GroupFallbackRide]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupFallbackRide>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GroupFallbackRideUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GroupFallbackRideTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GroupFallbackRide>(
      columnValues: columnValues(GroupFallbackRide.t.updateTable),
      where: where(GroupFallbackRide.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GroupFallbackRide]s in the list and returns the deleted rows.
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
  Future<List<GroupFallbackRide>> delete(
    _is.DatabaseSession session,
    List<GroupFallbackRide> rows, {
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GroupFallbackRide>(
      rows,
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GroupFallbackRide].
  Future<GroupFallbackRide> deleteRow(
    _is.DatabaseSession session,
    GroupFallbackRide row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GroupFallbackRide>(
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
  Future<List<GroupFallbackRide>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GroupFallbackRideTable> where,
    _is.OrderByBuilder<GroupFallbackRideTable>? orderBy,
    _is.OrderByListBuilder<GroupFallbackRideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GroupFallbackRide>(
      where: where(GroupFallbackRide.t),
      orderBy: orderBy?.call(GroupFallbackRide.t),
      orderByList: orderByList?.call(GroupFallbackRide.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupFallbackRideTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GroupFallbackRide>(
      where: where?.call(GroupFallbackRide.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GroupFallbackRide] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GroupFallbackRideTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GroupFallbackRide>(
      where: where(GroupFallbackRide.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class GroupFallbackRideAttachRowRepository {
  const GroupFallbackRideAttachRowRepository._();

  /// Creates a relation between the given [GroupFallbackRide] and [AuthUser]
  /// by setting the [GroupFallbackRide]'s foreign key `ownerAuthUserId` to refer to the [AuthUser].
  Future<void> ownerAuthUser(
    _is.DatabaseSession session,
    GroupFallbackRide groupFallbackRide,
    _iacs.AuthUser ownerAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (groupFallbackRide.id == null) {
      throw ArgumentError.notNull('groupFallbackRide.id');
    }
    if (ownerAuthUser.id == null) {
      throw ArgumentError.notNull('ownerAuthUser.id');
    }

    var $groupFallbackRide = groupFallbackRide.copyWith(
      ownerAuthUserId: ownerAuthUser.id,
    );
    await session.db.updateRow<GroupFallbackRide>(
      $groupFallbackRide,
      columns: [GroupFallbackRide.t.ownerAuthUserId],
      transaction: transaction,
    );
  }
}
