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
import '../account/user_role.dart' as _ie50qh8w;
import '../trackshowx/cancellation_type.dart' as _i98onudg;

abstract class RideCancellation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideCancellation._({
    this.id,
    required this.rideId,
    this.bookingId,
    required this.cancelledByAuthUserId,
    this.cancelledByAuthUser,
    required this.cancelledByRole,
    required this.cancellationType,
    required this.pickupLocation,
    required this.destination,
    required this.reason,
    required this.hoursBeforeRide,
    required this.scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) : backupTriggered = backupTriggered ?? false,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RideCancellation({
    int? id,
    required int rideId,
    int? bookingId,
    required _is.UuidValue cancelledByAuthUserId,
    _iacs.AuthUser? cancelledByAuthUser,
    required _ie50qh8w.UserRole cancelledByRole,
    required _i98onudg.CancellationType cancellationType,
    required String pickupLocation,
    required String destination,
    required String reason,
    required double hoursBeforeRide,
    required int scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) = _RideCancellationImpl;

  factory RideCancellation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideCancellation(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      bookingId: jsonSerialization['bookingId'] as int?,
      cancelledByAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['cancelledByAuthUserId'],
      ),
      cancelledByAuthUser: jsonSerialization['cancelledByAuthUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['cancelledByAuthUser'],
            ),
      cancelledByRole: _ie50qh8w.UserRole.fromJson(
        (jsonSerialization['cancelledByRole'] as String),
      ),
      cancellationType: _i98onudg.CancellationType.fromJson(
        (jsonSerialization['cancellationType'] as String),
      ),
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      reason: jsonSerialization['reason'] as String,
      hoursBeforeRide: (jsonSerialization['hoursBeforeRide'] as num).toDouble(),
      scoreDelta: jsonSerialization['scoreDelta'] as int,
      backupTriggered: jsonSerialization['backupTriggered'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['backupTriggered'],
            ),
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideCancellationTable();

  static const db = RideCancellationRepository._();

  @override
  int? id;

  int rideId;

  int? bookingId;

  _is.UuidValue cancelledByAuthUserId;

  _iacs.AuthUser? cancelledByAuthUser;

  _ie50qh8w.UserRole cancelledByRole;

  _i98onudg.CancellationType cancellationType;

  String pickupLocation;

  String destination;

  String reason;

  double hoursBeforeRide;

  int scoreDelta;

  bool backupTriggered;

  bool isDemoData;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideCancellation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideCancellation copyWith({
    int? id,
    int? rideId,
    int? bookingId,
    _is.UuidValue? cancelledByAuthUserId,
    _iacs.AuthUser? cancelledByAuthUser =
        const _UndefinedRideCancellation$cancelledByAuthUser(),
    _ie50qh8w.UserRole? cancelledByRole,
    _i98onudg.CancellationType? cancellationType,
    String? pickupLocation,
    String? destination,
    String? reason,
    double? hoursBeforeRide,
    int? scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideCancellation',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (bookingId != null) 'bookingId': bookingId,
      'cancelledByAuthUserId': cancelledByAuthUserId.toJson(),
      if (cancelledByAuthUser != null)
        'cancelledByAuthUser': cancelledByAuthUser?.toJson(),
      'cancelledByRole': cancelledByRole.toJson(),
      'cancellationType': cancellationType.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'reason': reason,
      'hoursBeforeRide': hoursBeforeRide,
      'scoreDelta': scoreDelta,
      'backupTriggered': backupTriggered,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideCancellation',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (bookingId != null) 'bookingId': bookingId,
      'cancelledByAuthUserId': cancelledByAuthUserId.toJson(),
      if (cancelledByAuthUser != null)
        'cancelledByAuthUser': cancelledByAuthUser?.toJson(),
      'cancelledByRole': cancelledByRole.toJson(),
      'cancellationType': cancellationType.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'reason': reason,
      'hoursBeforeRide': hoursBeforeRide,
      'scoreDelta': scoreDelta,
      'backupTriggered': backupTriggered,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideCancellationInclude include({
    _iacs.AuthUserInclude? cancelledByAuthUser,
  }) {
    return RideCancellationInclude._(cancelledByAuthUser: cancelledByAuthUser);
  }

  static RideCancellationIncludeList includeList({
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    RideCancellationInclude? include,
  }) {
    return RideCancellationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRideCancellation$cancelledByAuthUser
    extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRideCancellation$cancelledByAuthUser();
}

class _RideCancellationImpl extends RideCancellation {
  _RideCancellationImpl({
    int? id,
    required int rideId,
    int? bookingId,
    required _is.UuidValue cancelledByAuthUserId,
    _iacs.AuthUser? cancelledByAuthUser,
    required _ie50qh8w.UserRole cancelledByRole,
    required _i98onudg.CancellationType cancellationType,
    required String pickupLocation,
    required String destination,
    required String reason,
    required double hoursBeforeRide,
    required int scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         bookingId: bookingId,
         cancelledByAuthUserId: cancelledByAuthUserId,
         cancelledByAuthUser: cancelledByAuthUser,
         cancelledByRole: cancelledByRole,
         cancellationType: cancellationType,
         pickupLocation: pickupLocation,
         destination: destination,
         reason: reason,
         hoursBeforeRide: hoursBeforeRide,
         scoreDelta: scoreDelta,
         backupTriggered: backupTriggered,
         isDemoData: isDemoData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideCancellation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideCancellation copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? bookingId = _Undefined,
    _is.UuidValue? cancelledByAuthUserId,
    _iacs.AuthUser? cancelledByAuthUser =
        const _UndefinedRideCancellation$cancelledByAuthUser(),
    _ie50qh8w.UserRole? cancelledByRole,
    _i98onudg.CancellationType? cancellationType,
    String? pickupLocation,
    String? destination,
    String? reason,
    double? hoursBeforeRide,
    int? scoreDelta,
    bool? backupTriggered,
    bool? isDemoData,
    DateTime? createdAt,
  }) {
    return RideCancellation(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      bookingId: bookingId is int? ? bookingId : this.bookingId,
      cancelledByAuthUserId:
          cancelledByAuthUserId ?? this.cancelledByAuthUserId,
      cancelledByAuthUser: cancelledByAuthUser is _is.UndefinedSentinel
          ? this.cancelledByAuthUser?.copyWith()
          : cancelledByAuthUser,
      cancelledByRole: cancelledByRole ?? this.cancelledByRole,
      cancellationType: cancellationType ?? this.cancellationType,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      reason: reason ?? this.reason,
      hoursBeforeRide: hoursBeforeRide ?? this.hoursBeforeRide,
      scoreDelta: scoreDelta ?? this.scoreDelta,
      backupTriggered: backupTriggered ?? this.backupTriggered,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideCancellationUpdateTable
    extends _is.UpdateTable<RideCancellationTable> {
  RideCancellationUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> bookingId(int? value) => _is.ColumnValue(
    table.bookingId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> cancelledByAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.cancelledByAuthUserId,
    value,
  );

  _is.ColumnValue<_ie50qh8w.UserRole, _ie50qh8w.UserRole> cancelledByRole(
    _ie50qh8w.UserRole value,
  ) => _is.ColumnValue(
    table.cancelledByRole,
    value,
  );

  _is.ColumnValue<_i98onudg.CancellationType, _i98onudg.CancellationType>
  cancellationType(_i98onudg.CancellationType value) => _is.ColumnValue(
    table.cancellationType,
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

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<double, double> hoursBeforeRide(double value) =>
      _is.ColumnValue(
        table.hoursBeforeRide,
        value,
      );

  _is.ColumnValue<int, int> scoreDelta(int value) => _is.ColumnValue(
    table.scoreDelta,
    value,
  );

  _is.ColumnValue<bool, bool> backupTriggered(bool value) => _is.ColumnValue(
    table.backupTriggered,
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

class RideCancellationTable extends _is.Table<int?> {
  RideCancellationTable({super.tableRelation})
    : super(tableName: 'ride_cancellation') {
    updateTable = RideCancellationUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    bookingId = _is.ColumnInt(
      'bookingId',
      this,
    );
    cancelledByAuthUserId = _is.ColumnUuid(
      'cancelledByAuthUserId',
      this,
    );
    cancelledByRole = _is.ColumnEnum(
      'cancelledByRole',
      this,
      _is.EnumSerialization.byName,
    );
    cancellationType = _is.ColumnEnum(
      'cancellationType',
      this,
      _is.EnumSerialization.byName,
    );
    pickupLocation = _is.ColumnString(
      'pickupLocation',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    hoursBeforeRide = _is.ColumnDouble(
      'hoursBeforeRide',
      this,
    );
    scoreDelta = _is.ColumnInt(
      'scoreDelta',
      this,
    );
    backupTriggered = _is.ColumnBool(
      'backupTriggered',
      this,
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
  }

  late final RideCancellationUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt bookingId;

  late final _is.ColumnUuid cancelledByAuthUserId;

  _iacs.AuthUserTable? _cancelledByAuthUser;

  late final _is.ColumnEnum<_ie50qh8w.UserRole> cancelledByRole;

  late final _is.ColumnEnum<_i98onudg.CancellationType> cancellationType;

  late final _is.ColumnString pickupLocation;

  late final _is.ColumnString destination;

  late final _is.ColumnString reason;

  late final _is.ColumnDouble hoursBeforeRide;

  late final _is.ColumnInt scoreDelta;

  late final _is.ColumnBool backupTriggered;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get cancelledByAuthUser {
    if (_cancelledByAuthUser != null) return _cancelledByAuthUser!;
    _cancelledByAuthUser = _is.createRelationTable(
      relationFieldName: 'cancelledByAuthUser',
      field: RideCancellation.t.cancelledByAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _cancelledByAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    bookingId,
    cancelledByAuthUserId,
    cancelledByRole,
    cancellationType,
    pickupLocation,
    destination,
    reason,
    hoursBeforeRide,
    scoreDelta,
    backupTriggered,
    isDemoData,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'cancelledByAuthUser') {
      return cancelledByAuthUser;
    }
    return null;
  }
}

class RideCancellationInclude extends _is.IncludeObject {
  RideCancellationInclude._({_iacs.AuthUserInclude? cancelledByAuthUser}) {
    _cancelledByAuthUser = cancelledByAuthUser;
  }

  _iacs.AuthUserInclude? _cancelledByAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'cancelledByAuthUser': _cancelledByAuthUser,
  };

  @override
  _is.Table<int?> get table => RideCancellation.t;
}

class RideCancellationIncludeList extends _is.IncludeList {
  RideCancellationIncludeList._({
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideCancellation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideCancellation.t;
}

class RideCancellationRepository {
  const RideCancellationRepository._();

  final attachRow = const RideCancellationAttachRowRepository._();

  /// Returns a list of [RideCancellation]s matching the given query parameters.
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
  Future<List<RideCancellation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    _is.Transaction? transaction,
    RideCancellationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideCancellation>(
      where: where?.call(RideCancellation.t),
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideCancellation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideCancellation.t`.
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
  _ida.Stream<List<RideCancellation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    RideCancellationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideCancellation>(
      where: where?.call(RideCancellation.t),
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideCancellation] matching the given query parameters.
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
  Future<RideCancellation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    int? offset,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    _is.Transaction? transaction,
    RideCancellationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideCancellation>(
      where: where?.call(RideCancellation.t),
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideCancellation] by its [id] or null if no such row exists.
  Future<RideCancellation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RideCancellationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideCancellation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideCancellation]s in the list and returns the inserted rows.
  ///
  /// The returned [RideCancellation]s will have their `id` fields set.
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
  Future<List<RideCancellation>> insert(
    _is.DatabaseSession session,
    List<RideCancellation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideCancellation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideCancellation] and returns the inserted row.
  ///
  /// The returned [RideCancellation] will have its `id` field set.
  Future<RideCancellation> insertRow(
    _is.DatabaseSession session,
    RideCancellation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideCancellation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideCancellation]s in the list and returns the resulting rows.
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
  /// The returned [RideCancellation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideCancellation>> upsert(
    _is.DatabaseSession session,
    List<RideCancellation> rows, {
    required _is.ColumnSelections<RideCancellationTable> conflictColumns,
    _is.ColumnSelections<RideCancellationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideCancellationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideCancellation>(
      rows,
      conflictColumns: conflictColumns(RideCancellation.t),
      updateColumns: updateColumns?.call(RideCancellation.t),
      updateWhere: updateWhere?.call(RideCancellation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideCancellation] and returns the resulting row.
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
  /// The returned [RideCancellation] will have its `id` field set.
  Future<RideCancellation?> upsertRow(
    _is.DatabaseSession session,
    RideCancellation row, {
    required _is.ColumnSelections<RideCancellationTable> conflictColumns,
    _is.ColumnSelections<RideCancellationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideCancellationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideCancellation>(
      row,
      conflictColumns: conflictColumns(RideCancellation.t),
      updateColumns: updateColumns?.call(RideCancellation.t),
      updateWhere: updateWhere?.call(RideCancellation.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideCancellation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideCancellation>> update(
    _is.DatabaseSession session,
    List<RideCancellation> rows, {
    _is.ColumnSelections<RideCancellationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideCancellation>(
      rows,
      columns: columns?.call(RideCancellation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideCancellation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideCancellation> updateRow(
    _is.DatabaseSession session,
    RideCancellation row, {
    _is.ColumnSelections<RideCancellationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideCancellation>(
      row,
      columns: columns?.call(RideCancellation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideCancellation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideCancellation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideCancellationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideCancellation>(
      id,
      columnValues: columnValues(RideCancellation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideCancellation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideCancellation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideCancellationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideCancellationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideCancellation>(
      columnValues: columnValues(RideCancellation.t.updateTable),
      where: where(RideCancellation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideCancellation]s in the list and returns the deleted rows.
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
  Future<List<RideCancellation>> delete(
    _is.DatabaseSession session,
    List<RideCancellation> rows, {
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideCancellation>(
      rows,
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideCancellation].
  Future<RideCancellation> deleteRow(
    _is.DatabaseSession session,
    RideCancellation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideCancellation>(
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
  Future<List<RideCancellation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideCancellationTable> where,
    _is.OrderByBuilder<RideCancellationTable>? orderBy,
    _is.OrderByListBuilder<RideCancellationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideCancellation>(
      where: where(RideCancellation.t),
      orderBy: orderBy?.call(RideCancellation.t),
      orderByList: orderByList?.call(RideCancellation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideCancellationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideCancellation>(
      where: where?.call(RideCancellation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideCancellation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideCancellationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideCancellation>(
      where: where(RideCancellation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RideCancellationAttachRowRepository {
  const RideCancellationAttachRowRepository._();

  /// Creates a relation between the given [RideCancellation] and [AuthUser]
  /// by setting the [RideCancellation]'s foreign key `cancelledByAuthUserId` to refer to the [AuthUser].
  Future<void> cancelledByAuthUser(
    _is.DatabaseSession session,
    RideCancellation rideCancellation,
    _iacs.AuthUser cancelledByAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (rideCancellation.id == null) {
      throw ArgumentError.notNull('rideCancellation.id');
    }
    if (cancelledByAuthUser.id == null) {
      throw ArgumentError.notNull('cancelledByAuthUser.id');
    }

    var $rideCancellation = rideCancellation.copyWith(
      cancelledByAuthUserId: cancelledByAuthUser.id,
    );
    await session.db.updateRow<RideCancellation>(
      $rideCancellation,
      columns: [RideCancellation.t.cancelledByAuthUserId],
      transaction: transaction,
    );
  }
}
