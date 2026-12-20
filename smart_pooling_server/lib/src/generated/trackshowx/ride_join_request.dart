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
import '../rides/ride.dart' as _i4zwyplh;
import '../trackshowx/join_request_status.dart' as _iic8cnhv;

abstract class RideJoinRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideJoinRequest._({
    this.id,
    required this.rideId,
    this.ride,
    required this.passengerAuthUserId,
    this.passengerAuthUser,
    required this.driverAuthUserId,
    this.driverAuthUser,
    required this.passengerName,
    this.passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    this.message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : passengerReliabilityScore = passengerReliabilityScore ?? 100,
       seatsRequested = seatsRequested ?? 1,
       status = status ?? _iic8cnhv.JoinRequestStatus.pending,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideJoinRequest({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    required _is.UuidValue driverAuthUserId,
    _iacs.AuthUser? driverAuthUser,
    required String passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideJoinRequestImpl;

  factory RideJoinRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideJoinRequest(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      ride: jsonSerialization['ride'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_i4zwyplh.Ride>(
              jsonSerialization['ride'],
            ),
      passengerAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['passengerAuthUserId'],
      ),
      passengerAuthUser: jsonSerialization['passengerAuthUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['passengerAuthUser'],
            ),
      driverAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['driverAuthUserId'],
      ),
      driverAuthUser: jsonSerialization['driverAuthUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['driverAuthUser'],
            ),
      passengerName: jsonSerialization['passengerName'] as String,
      passengerPhone: jsonSerialization['passengerPhone'] as String?,
      passengerReliabilityScore:
          jsonSerialization['passengerReliabilityScore'] as int?,
      seatsRequested: jsonSerialization['seatsRequested'] as int?,
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _iic8cnhv.JoinRequestStatus.fromJson(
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

  static final t = RideJoinRequestTable();

  static const db = RideJoinRequestRepository._();

  @override
  int? id;

  int rideId;

  _i4zwyplh.Ride? ride;

  _is.UuidValue passengerAuthUserId;

  _iacs.AuthUser? passengerAuthUser;

  _is.UuidValue driverAuthUserId;

  _iacs.AuthUser? driverAuthUser;

  String passengerName;

  String? passengerPhone;

  int passengerReliabilityScore;

  int seatsRequested;

  String? message;

  _iic8cnhv.JoinRequestStatus status;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideJoinRequest copyWith({
    int? id,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideJoinRequest$ride(),
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    _is.UuidValue? driverAuthUserId,
    _iacs.AuthUser? driverAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    String? passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideJoinRequest',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJson(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      if (passengerPhone != null) 'passengerPhone': passengerPhone,
      'passengerReliabilityScore': passengerReliabilityScore,
      'seatsRequested': seatsRequested,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideJoinRequest',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJsonForProtocol(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      if (passengerPhone != null) 'passengerPhone': passengerPhone,
      'passengerReliabilityScore': passengerReliabilityScore,
      'seatsRequested': seatsRequested,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideJoinRequestInclude include({
    _i4zwyplh.RideInclude? ride,
    _iacs.AuthUserInclude? passengerAuthUser,
    _iacs.AuthUserInclude? driverAuthUser,
  }) {
    return RideJoinRequestInclude._(
      ride: ride,
      passengerAuthUser: passengerAuthUser,
      driverAuthUser: driverAuthUser,
    );
  }

  static RideJoinRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    RideJoinRequestInclude? include,
  }) {
    return RideJoinRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRideJoinRequest$ride extends _is.UndefinedSentinel
    implements _i4zwyplh.Ride {
  const _UndefinedRideJoinRequest$ride();
}

class _UndefinedRideJoinRequest$passengerAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRideJoinRequest$passengerAuthUser();
}

class _RideJoinRequestImpl extends RideJoinRequest {
  _RideJoinRequestImpl({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    required _is.UuidValue driverAuthUserId,
    _iacs.AuthUser? driverAuthUser,
    required String passengerName,
    String? passengerPhone,
    int? passengerReliabilityScore,
    int? seatsRequested,
    String? message,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         ride: ride,
         passengerAuthUserId: passengerAuthUserId,
         passengerAuthUser: passengerAuthUser,
         driverAuthUserId: driverAuthUserId,
         driverAuthUser: driverAuthUser,
         passengerName: passengerName,
         passengerPhone: passengerPhone,
         passengerReliabilityScore: passengerReliabilityScore,
         seatsRequested: seatsRequested,
         message: message,
         status: status,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideJoinRequest copyWith({
    Object? id = _Undefined,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideJoinRequest$ride(),
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    _is.UuidValue? driverAuthUserId,
    _iacs.AuthUser? driverAuthUser =
        const _UndefinedRideJoinRequest$passengerAuthUser(),
    String? passengerName,
    Object? passengerPhone = _Undefined,
    int? passengerReliabilityScore,
    int? seatsRequested,
    Object? message = _Undefined,
    _iic8cnhv.JoinRequestStatus? status,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideJoinRequest(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      ride: ride is _is.UndefinedSentinel ? this.ride?.copyWith() : ride,
      passengerAuthUserId: passengerAuthUserId ?? this.passengerAuthUserId,
      passengerAuthUser: passengerAuthUser is _is.UndefinedSentinel
          ? this.passengerAuthUser?.copyWith()
          : passengerAuthUser,
      driverAuthUserId: driverAuthUserId ?? this.driverAuthUserId,
      driverAuthUser: driverAuthUser is _is.UndefinedSentinel
          ? this.driverAuthUser?.copyWith()
          : driverAuthUser,
      passengerName: passengerName ?? this.passengerName,
      passengerPhone: passengerPhone is String?
          ? passengerPhone
          : this.passengerPhone,
      passengerReliabilityScore:
          passengerReliabilityScore ?? this.passengerReliabilityScore,
      seatsRequested: seatsRequested ?? this.seatsRequested,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideJoinRequestUpdateTable extends _is.UpdateTable<RideJoinRequestTable> {
  RideJoinRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> passengerAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.passengerAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> driverAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.driverAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> passengerName(String value) =>
      _is.ColumnValue(
        table.passengerName,
        value,
      );

  _is.ColumnValue<String, String> passengerPhone(String? value) =>
      _is.ColumnValue(
        table.passengerPhone,
        value,
      );

  _is.ColumnValue<int, int> passengerReliabilityScore(int value) =>
      _is.ColumnValue(
        table.passengerReliabilityScore,
        value,
      );

  _is.ColumnValue<int, int> seatsRequested(int value) => _is.ColumnValue(
    table.seatsRequested,
    value,
  );

  _is.ColumnValue<String, String> message(String? value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<_iic8cnhv.JoinRequestStatus, _iic8cnhv.JoinRequestStatus>
  status(_iic8cnhv.JoinRequestStatus value) => _is.ColumnValue(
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

class RideJoinRequestTable extends _is.Table<int?> {
  RideJoinRequestTable({super.tableRelation})
    : super(tableName: 'ride_join_request') {
    updateTable = RideJoinRequestUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    passengerAuthUserId = _is.ColumnUuid(
      'passengerAuthUserId',
      this,
    );
    driverAuthUserId = _is.ColumnUuid(
      'driverAuthUserId',
      this,
    );
    passengerName = _is.ColumnString(
      'passengerName',
      this,
    );
    passengerPhone = _is.ColumnString(
      'passengerPhone',
      this,
    );
    passengerReliabilityScore = _is.ColumnInt(
      'passengerReliabilityScore',
      this,
      hasDefault: true,
    );
    seatsRequested = _is.ColumnInt(
      'seatsRequested',
      this,
      hasDefault: true,
    );
    message = _is.ColumnString(
      'message',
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

  late final RideJoinRequestUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  _i4zwyplh.RideTable? _ride;

  late final _is.ColumnUuid passengerAuthUserId;

  _iacs.AuthUserTable? _passengerAuthUser;

  late final _is.ColumnUuid driverAuthUserId;

  _iacs.AuthUserTable? _driverAuthUser;

  late final _is.ColumnString passengerName;

  late final _is.ColumnString passengerPhone;

  late final _is.ColumnInt passengerReliabilityScore;

  late final _is.ColumnInt seatsRequested;

  late final _is.ColumnString message;

  late final _is.ColumnEnum<_iic8cnhv.JoinRequestStatus> status;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _i4zwyplh.RideTable get ride {
    if (_ride != null) return _ride!;
    _ride = _is.createRelationTable(
      relationFieldName: 'ride',
      field: RideJoinRequest.t.rideId,
      foreignField: _i4zwyplh.Ride.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4zwyplh.RideTable(tableRelation: foreignTableRelation),
    );
    return _ride!;
  }

  _iacs.AuthUserTable get passengerAuthUser {
    if (_passengerAuthUser != null) return _passengerAuthUser!;
    _passengerAuthUser = _is.createRelationTable(
      relationFieldName: 'passengerAuthUser',
      field: RideJoinRequest.t.passengerAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _passengerAuthUser!;
  }

  _iacs.AuthUserTable get driverAuthUser {
    if (_driverAuthUser != null) return _driverAuthUser!;
    _driverAuthUser = _is.createRelationTable(
      relationFieldName: 'driverAuthUser',
      field: RideJoinRequest.t.driverAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _driverAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    passengerAuthUserId,
    driverAuthUserId,
    passengerName,
    passengerPhone,
    passengerReliabilityScore,
    seatsRequested,
    message,
    status,
    isDemoData,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'ride') {
      return ride;
    }
    if (relationField == 'passengerAuthUser') {
      return passengerAuthUser;
    }
    if (relationField == 'driverAuthUser') {
      return driverAuthUser;
    }
    return null;
  }
}

class RideJoinRequestInclude extends _is.IncludeObject {
  RideJoinRequestInclude._({
    _i4zwyplh.RideInclude? ride,
    _iacs.AuthUserInclude? passengerAuthUser,
    _iacs.AuthUserInclude? driverAuthUser,
  }) {
    _ride = ride;
    _passengerAuthUser = passengerAuthUser;
    _driverAuthUser = driverAuthUser;
  }

  _i4zwyplh.RideInclude? _ride;

  _iacs.AuthUserInclude? _passengerAuthUser;

  _iacs.AuthUserInclude? _driverAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'ride': _ride,
    'passengerAuthUser': _passengerAuthUser,
    'driverAuthUser': _driverAuthUser,
  };

  @override
  _is.Table<int?> get table => RideJoinRequest.t;
}

class RideJoinRequestIncludeList extends _is.IncludeList {
  RideJoinRequestIncludeList._({
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideJoinRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideJoinRequest.t;
}

class RideJoinRequestRepository {
  const RideJoinRequestRepository._();

  final attachRow = const RideJoinRequestAttachRowRepository._();

  /// Returns a list of [RideJoinRequest]s matching the given query parameters.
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
  Future<List<RideJoinRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    _is.Transaction? transaction,
    RideJoinRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideJoinRequest>(
      where: where?.call(RideJoinRequest.t),
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideJoinRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideJoinRequest.t`.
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
  _ida.Stream<List<RideJoinRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    RideJoinRequestInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideJoinRequest>(
      where: where?.call(RideJoinRequest.t),
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideJoinRequest] matching the given query parameters.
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
  Future<RideJoinRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    _is.Transaction? transaction,
    RideJoinRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideJoinRequest>(
      where: where?.call(RideJoinRequest.t),
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideJoinRequest] by its [id] or null if no such row exists.
  Future<RideJoinRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RideJoinRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideJoinRequest>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideJoinRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RideJoinRequest]s will have their `id` fields set.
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
  Future<List<RideJoinRequest>> insert(
    _is.DatabaseSession session,
    List<RideJoinRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideJoinRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideJoinRequest] and returns the inserted row.
  ///
  /// The returned [RideJoinRequest] will have its `id` field set.
  Future<RideJoinRequest> insertRow(
    _is.DatabaseSession session,
    RideJoinRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideJoinRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideJoinRequest]s in the list and returns the resulting rows.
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
  /// The returned [RideJoinRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideJoinRequest>> upsert(
    _is.DatabaseSession session,
    List<RideJoinRequest> rows, {
    required _is.ColumnSelections<RideJoinRequestTable> conflictColumns,
    _is.ColumnSelections<RideJoinRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideJoinRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideJoinRequest>(
      rows,
      conflictColumns: conflictColumns(RideJoinRequest.t),
      updateColumns: updateColumns?.call(RideJoinRequest.t),
      updateWhere: updateWhere?.call(RideJoinRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideJoinRequest] and returns the resulting row.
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
  /// The returned [RideJoinRequest] will have its `id` field set.
  Future<RideJoinRequest?> upsertRow(
    _is.DatabaseSession session,
    RideJoinRequest row, {
    required _is.ColumnSelections<RideJoinRequestTable> conflictColumns,
    _is.ColumnSelections<RideJoinRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideJoinRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideJoinRequest>(
      row,
      conflictColumns: conflictColumns(RideJoinRequest.t),
      updateColumns: updateColumns?.call(RideJoinRequest.t),
      updateWhere: updateWhere?.call(RideJoinRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideJoinRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideJoinRequest>> update(
    _is.DatabaseSession session,
    List<RideJoinRequest> rows, {
    _is.ColumnSelections<RideJoinRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideJoinRequest>(
      rows,
      columns: columns?.call(RideJoinRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideJoinRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideJoinRequest> updateRow(
    _is.DatabaseSession session,
    RideJoinRequest row, {
    _is.ColumnSelections<RideJoinRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideJoinRequest>(
      row,
      columns: columns?.call(RideJoinRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideJoinRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideJoinRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideJoinRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideJoinRequest>(
      id,
      columnValues: columnValues(RideJoinRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideJoinRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideJoinRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideJoinRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideJoinRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideJoinRequest>(
      columnValues: columnValues(RideJoinRequest.t.updateTable),
      where: where(RideJoinRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideJoinRequest]s in the list and returns the deleted rows.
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
  Future<List<RideJoinRequest>> delete(
    _is.DatabaseSession session,
    List<RideJoinRequest> rows, {
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideJoinRequest>(
      rows,
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideJoinRequest].
  Future<RideJoinRequest> deleteRow(
    _is.DatabaseSession session,
    RideJoinRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideJoinRequest>(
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
  Future<List<RideJoinRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideJoinRequestTable> where,
    _is.OrderByBuilder<RideJoinRequestTable>? orderBy,
    _is.OrderByListBuilder<RideJoinRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideJoinRequest>(
      where: where(RideJoinRequest.t),
      orderBy: orderBy?.call(RideJoinRequest.t),
      orderByList: orderByList?.call(RideJoinRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideJoinRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideJoinRequest>(
      where: where?.call(RideJoinRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideJoinRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideJoinRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideJoinRequest>(
      where: where(RideJoinRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RideJoinRequestAttachRowRepository {
  const RideJoinRequestAttachRowRepository._();

  /// Creates a relation between the given [RideJoinRequest] and [Ride]
  /// by setting the [RideJoinRequest]'s foreign key `rideId` to refer to the [Ride].
  Future<void> ride(
    _is.DatabaseSession session,
    RideJoinRequest rideJoinRequest,
    _i4zwyplh.Ride ride, {
    _is.Transaction? transaction,
  }) async {
    if (rideJoinRequest.id == null) {
      throw ArgumentError.notNull('rideJoinRequest.id');
    }
    if (ride.id == null) {
      throw ArgumentError.notNull('ride.id');
    }

    var $rideJoinRequest = rideJoinRequest.copyWith(rideId: ride.id);
    await session.db.updateRow<RideJoinRequest>(
      $rideJoinRequest,
      columns: [RideJoinRequest.t.rideId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RideJoinRequest] and [AuthUser]
  /// by setting the [RideJoinRequest]'s foreign key `passengerAuthUserId` to refer to the [AuthUser].
  Future<void> passengerAuthUser(
    _is.DatabaseSession session,
    RideJoinRequest rideJoinRequest,
    _iacs.AuthUser passengerAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (rideJoinRequest.id == null) {
      throw ArgumentError.notNull('rideJoinRequest.id');
    }
    if (passengerAuthUser.id == null) {
      throw ArgumentError.notNull('passengerAuthUser.id');
    }

    var $rideJoinRequest = rideJoinRequest.copyWith(
      passengerAuthUserId: passengerAuthUser.id,
    );
    await session.db.updateRow<RideJoinRequest>(
      $rideJoinRequest,
      columns: [RideJoinRequest.t.passengerAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RideJoinRequest] and [AuthUser]
  /// by setting the [RideJoinRequest]'s foreign key `driverAuthUserId` to refer to the [AuthUser].
  Future<void> driverAuthUser(
    _is.DatabaseSession session,
    RideJoinRequest rideJoinRequest,
    _iacs.AuthUser driverAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (rideJoinRequest.id == null) {
      throw ArgumentError.notNull('rideJoinRequest.id');
    }
    if (driverAuthUser.id == null) {
      throw ArgumentError.notNull('driverAuthUser.id');
    }

    var $rideJoinRequest = rideJoinRequest.copyWith(
      driverAuthUserId: driverAuthUser.id,
    );
    await session.db.updateRow<RideJoinRequest>(
      $rideJoinRequest,
      columns: [RideJoinRequest.t.driverAuthUserId],
      transaction: transaction,
    );
  }
}
