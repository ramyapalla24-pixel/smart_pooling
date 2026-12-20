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

abstract class UserReward
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserReward._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.badgeKey,
    required this.title,
    required this.description,
    required this.points,
    required this.category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) : isDemoData = isDemoData ?? false,
       earnedAt = earnedAt ?? DateTime.now();

  factory UserReward({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String badgeKey,
    required String title,
    required String description,
    required int points,
    required String category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) = _UserRewardImpl;

  factory UserReward.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserReward(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      badgeKey: jsonSerialization['badgeKey'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      points: jsonSerialization['points'] as int,
      category: jsonSerialization['category'] as String,
      isDemoData: jsonSerialization['isDemoData'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoData']),
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  static final t = UserRewardTable();

  static const db = UserRewardRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String badgeKey;

  String title;

  String description;

  int points;

  String category;

  bool isDemoData;

  DateTime earnedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserReward copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedUserReward$authUser(),
    String? badgeKey,
    String? title,
    String? description,
    int? points,
    String? category,
    bool? isDemoData,
    DateTime? earnedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'points': points,
      'category': category,
      'isDemoData': isDemoData,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserReward',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'points': points,
      'category': category,
      'isDemoData': isDemoData,
      'earnedAt': earnedAt.toJson(),
    };
  }

  static UserRewardInclude include({_iacs.AuthUserInclude? authUser}) {
    return UserRewardInclude._(authUser: authUser);
  }

  static UserRewardIncludeList includeList({
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    UserRewardInclude? include,
  }) {
    return UserRewardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserReward$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedUserReward$authUser();
}

class _UserRewardImpl extends UserReward {
  _UserRewardImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String badgeKey,
    required String title,
    required String description,
    required int points,
    required String category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         badgeKey: badgeKey,
         title: title,
         description: description,
         points: points,
         category: category,
         isDemoData: isDemoData,
         earnedAt: earnedAt,
       );

  /// Returns a shallow copy of this [UserReward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserReward copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedUserReward$authUser(),
    String? badgeKey,
    String? title,
    String? description,
    int? points,
    String? category,
    bool? isDemoData,
    DateTime? earnedAt,
  }) {
    return UserReward(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      badgeKey: badgeKey ?? this.badgeKey,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      category: category ?? this.category,
      isDemoData: isDemoData ?? this.isDemoData,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }
}

class UserRewardUpdateTable extends _is.UpdateTable<UserRewardTable> {
  UserRewardUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> badgeKey(String value) => _is.ColumnValue(
    table.badgeKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<bool, bool> isDemoData(bool value) => _is.ColumnValue(
    table.isDemoData,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> earnedAt(DateTime value) =>
      _is.ColumnValue(
        table.earnedAt,
        value,
      );
}

class UserRewardTable extends _is.Table<int?> {
  UserRewardTable({super.tableRelation}) : super(tableName: 'user_reward') {
    updateTable = UserRewardUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    badgeKey = _is.ColumnString(
      'badgeKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    isDemoData = _is.ColumnBool(
      'isDemoData',
      this,
      hasDefault: true,
    );
    earnedAt = _is.ColumnDateTime(
      'earnedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserRewardUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString badgeKey;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnInt points;

  late final _is.ColumnString category;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime earnedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: UserReward.t.authUserId,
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
    badgeKey,
    title,
    description,
    points,
    category,
    isDemoData,
    earnedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class UserRewardInclude extends _is.IncludeObject {
  UserRewardInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => UserReward.t;
}

class UserRewardIncludeList extends _is.IncludeList {
  UserRewardIncludeList._({
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserReward.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserReward.t;
}

class UserRewardRepository {
  const UserRewardRepository._();

  final attachRow = const UserRewardAttachRowRepository._();

  /// Returns a list of [UserReward]s matching the given query parameters.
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
  Future<List<UserReward>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    _is.Transaction? transaction,
    UserRewardInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserReward>(
      where: where?.call(UserReward.t),
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserReward]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserReward.t`.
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
  _ida.Stream<List<UserReward>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    UserRewardInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserReward>(
      where: where?.call(UserReward.t),
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserReward] matching the given query parameters.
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
  Future<UserReward?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    int? offset,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    _is.Transaction? transaction,
    UserRewardInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserReward>(
      where: where?.call(UserReward.t),
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserReward] by its [id] or null if no such row exists.
  Future<UserReward?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    UserRewardInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserReward>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserReward]s in the list and returns the inserted rows.
  ///
  /// The returned [UserReward]s will have their `id` fields set.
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
  Future<List<UserReward>> insert(
    _is.DatabaseSession session,
    List<UserReward> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserReward>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserReward] and returns the inserted row.
  ///
  /// The returned [UserReward] will have its `id` field set.
  Future<UserReward> insertRow(
    _is.DatabaseSession session,
    UserReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserReward>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserReward]s in the list and returns the resulting rows.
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
  /// The returned [UserReward]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserReward>> upsert(
    _is.DatabaseSession session,
    List<UserReward> rows, {
    required _is.ColumnSelections<UserRewardTable> conflictColumns,
    _is.ColumnSelections<UserRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<UserRewardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserReward>(
      rows,
      conflictColumns: conflictColumns(UserReward.t),
      updateColumns: updateColumns?.call(UserReward.t),
      updateWhere: updateWhere?.call(UserReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserReward] and returns the resulting row.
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
  /// The returned [UserReward] will have its `id` field set.
  Future<UserReward?> upsertRow(
    _is.DatabaseSession session,
    UserReward row, {
    required _is.ColumnSelections<UserRewardTable> conflictColumns,
    _is.ColumnSelections<UserRewardTable>? updateColumns,
    _is.WhereExpressionBuilder<UserRewardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserReward>(
      row,
      conflictColumns: conflictColumns(UserReward.t),
      updateColumns: updateColumns?.call(UserReward.t),
      updateWhere: updateWhere?.call(UserReward.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserReward]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserReward>> update(
    _is.DatabaseSession session,
    List<UserReward> rows, {
    _is.ColumnSelections<UserRewardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserReward>(
      rows,
      columns: columns?.call(UserReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserReward]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserReward> updateRow(
    _is.DatabaseSession session,
    UserReward row, {
    _is.ColumnSelections<UserRewardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserReward>(
      row,
      columns: columns?.call(UserReward.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserReward] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserReward?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserRewardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserReward>(
      id,
      columnValues: columnValues(UserReward.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserReward]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserReward>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserRewardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserRewardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserReward>(
      columnValues: columnValues(UserReward.t.updateTable),
      where: where(UserReward.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserReward]s in the list and returns the deleted rows.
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
  Future<List<UserReward>> delete(
    _is.DatabaseSession session,
    List<UserReward> rows, {
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserReward>(
      rows,
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserReward].
  Future<UserReward> deleteRow(
    _is.DatabaseSession session,
    UserReward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserReward>(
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
  Future<List<UserReward>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserRewardTable> where,
    _is.OrderByBuilder<UserRewardTable>? orderBy,
    _is.OrderByListBuilder<UserRewardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserReward>(
      where: where(UserReward.t),
      orderBy: orderBy?.call(UserReward.t),
      orderByList: orderByList?.call(UserReward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRewardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserReward>(
      where: where?.call(UserReward.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserReward] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserRewardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserReward>(
      where: where(UserReward.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class UserRewardAttachRowRepository {
  const UserRewardAttachRowRepository._();

  /// Creates a relation between the given [UserReward] and [AuthUser]
  /// by setting the [UserReward]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    UserReward userReward,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (userReward.id == null) {
      throw ArgumentError.notNull('userReward.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $userReward = userReward.copyWith(authUserId: authUser.id);
    await session.db.updateRow<UserReward>(
      $userReward,
      columns: [UserReward.t.authUserId],
      transaction: transaction,
    );
  }
}
