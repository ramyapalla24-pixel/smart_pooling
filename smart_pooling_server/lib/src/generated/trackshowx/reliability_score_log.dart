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

abstract class ReliabilityScoreLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ReliabilityScoreLog._({
    this.id,
    required this.authUserId,
    this.authUser,
    this.rideId,
    required this.eventType,
    required this.scoreDelta,
    required this.previousScore,
    required this.newScore,
    required this.reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) : isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ReliabilityScoreLog({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    int? rideId,
    required String eventType,
    required int scoreDelta,
    required int previousScore,
    required int newScore,
    required String reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) = _ReliabilityScoreLogImpl;

  factory ReliabilityScoreLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReliabilityScoreLog(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      rideId: jsonSerialization['rideId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      scoreDelta: jsonSerialization['scoreDelta'] as int,
      previousScore: jsonSerialization['previousScore'] as int,
      newScore: jsonSerialization['newScore'] as int,
      reason: jsonSerialization['reason'] as String,
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ReliabilityScoreLogTable();

  static const db = ReliabilityScoreLogRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int? rideId;

  String eventType;

  int scoreDelta;

  int previousScore;

  int newScore;

  String reason;

  bool isDemoData;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReliabilityScoreLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReliabilityScoreLog copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedReliabilityScoreLog$authUser(),
    int? rideId,
    String? eventType,
    int? scoreDelta,
    int? previousScore,
    int? newScore,
    String? reason,
    bool? isDemoData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityScoreLog',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'scoreDelta': scoreDelta,
      'previousScore': previousScore,
      'newScore': newScore,
      'reason': reason,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityScoreLog',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'scoreDelta': scoreDelta,
      'previousScore': previousScore,
      'newScore': newScore,
      'reason': reason,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  static ReliabilityScoreLogInclude include({_iacs.AuthUserInclude? authUser}) {
    return ReliabilityScoreLogInclude._(authUser: authUser);
  }

  static ReliabilityScoreLogIncludeList includeList({
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    ReliabilityScoreLogInclude? include,
  }) {
    return ReliabilityScoreLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedReliabilityScoreLog$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedReliabilityScoreLog$authUser();
}

class _ReliabilityScoreLogImpl extends ReliabilityScoreLog {
  _ReliabilityScoreLogImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    int? rideId,
    required String eventType,
    required int scoreDelta,
    required int previousScore,
    required int newScore,
    required String reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         rideId: rideId,
         eventType: eventType,
         scoreDelta: scoreDelta,
         previousScore: previousScore,
         newScore: newScore,
         reason: reason,
         isDemoData: isDemoData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReliabilityScoreLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReliabilityScoreLog copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedReliabilityScoreLog$authUser(),
    Object? rideId = _Undefined,
    String? eventType,
    int? scoreDelta,
    int? previousScore,
    int? newScore,
    String? reason,
    bool? isDemoData,
    DateTime? createdAt,
  }) {
    return ReliabilityScoreLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      rideId: rideId is int? ? rideId : this.rideId,
      eventType: eventType ?? this.eventType,
      scoreDelta: scoreDelta ?? this.scoreDelta,
      previousScore: previousScore ?? this.previousScore,
      newScore: newScore ?? this.newScore,
      reason: reason ?? this.reason,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ReliabilityScoreLogUpdateTable
    extends _is.UpdateTable<ReliabilityScoreLogTable> {
  ReliabilityScoreLogUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> rideId(int? value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<int, int> scoreDelta(int value) => _is.ColumnValue(
    table.scoreDelta,
    value,
  );

  _is.ColumnValue<int, int> previousScore(int value) => _is.ColumnValue(
    table.previousScore,
    value,
  );

  _is.ColumnValue<int, int> newScore(int value) => _is.ColumnValue(
    table.newScore,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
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
}

class ReliabilityScoreLogTable extends _is.Table<int?> {
  ReliabilityScoreLogTable({super.tableRelation})
    : super(tableName: 'reliability_score_log') {
    updateTable = ReliabilityScoreLogUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    scoreDelta = _is.ColumnInt(
      'scoreDelta',
      this,
    );
    previousScore = _is.ColumnInt(
      'previousScore',
      this,
    );
    newScore = _is.ColumnInt(
      'newScore',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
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
  }

  late final ReliabilityScoreLogUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt rideId;

  late final _is.ColumnString eventType;

  late final _is.ColumnInt scoreDelta;

  late final _is.ColumnInt previousScore;

  late final _is.ColumnInt newScore;

  late final _is.ColumnString reason;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: ReliabilityScoreLog.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    rideId,
    eventType,
    scoreDelta,
    previousScore,
    newScore,
    reason,
    isDemoData,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class ReliabilityScoreLogInclude extends _is.IncludeObject {
  ReliabilityScoreLogInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => ReliabilityScoreLog.t;
}

class ReliabilityScoreLogIncludeList extends _is.IncludeList {
  ReliabilityScoreLogIncludeList._({
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReliabilityScoreLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ReliabilityScoreLog.t;
}

class ReliabilityScoreLogRepository {
  const ReliabilityScoreLogRepository._();

  final attachRow = const ReliabilityScoreLogAttachRowRepository._();

  /// Returns a list of [ReliabilityScoreLog]s matching the given query parameters.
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
  Future<List<ReliabilityScoreLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    _is.Transaction? transaction,
    ReliabilityScoreLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReliabilityScoreLog>(
      where: where?.call(ReliabilityScoreLog.t),
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReliabilityScoreLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReliabilityScoreLog.t`.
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
  _ida.Stream<List<ReliabilityScoreLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    ReliabilityScoreLogInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReliabilityScoreLog>(
      where: where?.call(ReliabilityScoreLog.t),
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReliabilityScoreLog] matching the given query parameters.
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
  Future<ReliabilityScoreLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    int? offset,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    _is.Transaction? transaction,
    ReliabilityScoreLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReliabilityScoreLog>(
      where: where?.call(ReliabilityScoreLog.t),
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReliabilityScoreLog] by its [id] or null if no such row exists.
  Future<ReliabilityScoreLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ReliabilityScoreLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReliabilityScoreLog>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReliabilityScoreLog]s in the list and returns the inserted rows.
  ///
  /// The returned [ReliabilityScoreLog]s will have their `id` fields set.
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
  Future<List<ReliabilityScoreLog>> insert(
    _is.DatabaseSession session,
    List<ReliabilityScoreLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReliabilityScoreLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReliabilityScoreLog] and returns the inserted row.
  ///
  /// The returned [ReliabilityScoreLog] will have its `id` field set.
  Future<ReliabilityScoreLog> insertRow(
    _is.DatabaseSession session,
    ReliabilityScoreLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReliabilityScoreLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReliabilityScoreLog]s in the list and returns the resulting rows.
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
  /// The returned [ReliabilityScoreLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityScoreLog>> upsert(
    _is.DatabaseSession session,
    List<ReliabilityScoreLog> rows, {
    required _is.ColumnSelections<ReliabilityScoreLogTable> conflictColumns,
    _is.ColumnSelections<ReliabilityScoreLogTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReliabilityScoreLog>(
      rows,
      conflictColumns: conflictColumns(ReliabilityScoreLog.t),
      updateColumns: updateColumns?.call(ReliabilityScoreLog.t),
      updateWhere: updateWhere?.call(ReliabilityScoreLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReliabilityScoreLog] and returns the resulting row.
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
  /// The returned [ReliabilityScoreLog] will have its `id` field set.
  Future<ReliabilityScoreLog?> upsertRow(
    _is.DatabaseSession session,
    ReliabilityScoreLog row, {
    required _is.ColumnSelections<ReliabilityScoreLogTable> conflictColumns,
    _is.ColumnSelections<ReliabilityScoreLogTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReliabilityScoreLog>(
      row,
      conflictColumns: conflictColumns(ReliabilityScoreLog.t),
      updateColumns: updateColumns?.call(ReliabilityScoreLog.t),
      updateWhere: updateWhere?.call(ReliabilityScoreLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityScoreLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityScoreLog>> update(
    _is.DatabaseSession session,
    List<ReliabilityScoreLog> rows, {
    _is.ColumnSelections<ReliabilityScoreLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReliabilityScoreLog>(
      rows,
      columns: columns?.call(ReliabilityScoreLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReliabilityScoreLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReliabilityScoreLog> updateRow(
    _is.DatabaseSession session,
    ReliabilityScoreLog row, {
    _is.ColumnSelections<ReliabilityScoreLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReliabilityScoreLog>(
      row,
      columns: columns?.call(ReliabilityScoreLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReliabilityScoreLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReliabilityScoreLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReliabilityScoreLogUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReliabilityScoreLog>(
      id,
      columnValues: columnValues(ReliabilityScoreLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityScoreLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityScoreLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReliabilityScoreLogUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReliabilityScoreLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReliabilityScoreLog>(
      columnValues: columnValues(ReliabilityScoreLog.t.updateTable),
      where: where(ReliabilityScoreLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReliabilityScoreLog]s in the list and returns the deleted rows.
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
  Future<List<ReliabilityScoreLog>> delete(
    _is.DatabaseSession session,
    List<ReliabilityScoreLog> rows, {
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReliabilityScoreLog>(
      rows,
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReliabilityScoreLog].
  Future<ReliabilityScoreLog> deleteRow(
    _is.DatabaseSession session,
    ReliabilityScoreLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReliabilityScoreLog>(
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
  Future<List<ReliabilityScoreLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityScoreLogTable> where,
    _is.OrderByBuilder<ReliabilityScoreLogTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityScoreLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReliabilityScoreLog>(
      where: where(ReliabilityScoreLog.t),
      orderBy: orderBy?.call(ReliabilityScoreLog.t),
      orderByList: orderByList?.call(ReliabilityScoreLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityScoreLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReliabilityScoreLog>(
      where: where?.call(ReliabilityScoreLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReliabilityScoreLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityScoreLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReliabilityScoreLog>(
      where: where(ReliabilityScoreLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ReliabilityScoreLogAttachRowRepository {
  const ReliabilityScoreLogAttachRowRepository._();

  /// Creates a relation between the given [ReliabilityScoreLog] and [AuthUser]
  /// by setting the [ReliabilityScoreLog]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    ReliabilityScoreLog reliabilityScoreLog,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (reliabilityScoreLog.id == null) {
      throw ArgumentError.notNull('reliabilityScoreLog.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $reliabilityScoreLog = reliabilityScoreLog.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<ReliabilityScoreLog>(
      $reliabilityScoreLog,
      columns: [ReliabilityScoreLog.t.authUserId],
      transaction: transaction,
    );
  }
}
