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

abstract class UserAccountProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserAccountProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.email,
    required this.phone,
    _ie50qh8w.UserRole? role,
    this.photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _ie50qh8w.UserRole.passenger,
       reliabilityScore = reliabilityScore ?? 100,
       completedRidesCount = completedRidesCount ?? 0,
       cancelledRidesCount = cancelledRidesCount ?? 0,
       noShowCount = noShowCount ?? 0,
       rewardPoints = rewardPoints ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserAccountProfile({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserAccountProfileImpl;

  factory UserAccountProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserAccountProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ie50qh8w.UserRole.fromJson((jsonSerialization['role'] as String)),
      photoUrl: jsonSerialization['photoUrl'] as String?,
      reliabilityScore: jsonSerialization['reliabilityScore'] as int?,
      completedRidesCount: jsonSerialization['completedRidesCount'] as int?,
      cancelledRidesCount: jsonSerialization['cancelledRidesCount'] as int?,
      noShowCount: jsonSerialization['noShowCount'] as int?,
      rewardPoints: jsonSerialization['rewardPoints'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserAccountProfileTable();

  static const db = UserAccountProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  /// The [AuthUser] this TrackShowX profile belongs to.
  _iacs.AuthUser? authUser;

  /// User's full display name.
  String fullName;

  /// Normalized (lowercased) unique email address.
  String email;

  /// User's phone number.
  String phone;

  /// Primary TrackShowX role (driver or passenger).
  _ie50qh8w.UserRole role;

  /// Optional profile photo URL.
  String? photoUrl;

  /// Persisted reliability score (0–100).
  int reliabilityScore;

  /// Total completed rides.
  int completedRidesCount;

  /// Total cancelled rides.
  int cancelledRidesCount;

  /// Total no-show incidents.
  int noShowCount;

  /// Accumulated TrackShowX reward points.
  int rewardPoints;

  /// Timestamp when the profile was created.
  DateTime createdAt;

  /// Timestamp when the profile was last updated.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserAccountProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserAccountProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedUserAccountProfile$authUser(),
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserAccountProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      if (photoUrl != null) 'photoUrl': photoUrl,
      'reliabilityScore': reliabilityScore,
      'completedRidesCount': completedRidesCount,
      'cancelledRidesCount': cancelledRidesCount,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserAccountProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      if (photoUrl != null) 'photoUrl': photoUrl,
      'reliabilityScore': reliabilityScore,
      'completedRidesCount': completedRidesCount,
      'cancelledRidesCount': cancelledRidesCount,
      'noShowCount': noShowCount,
      'rewardPoints': rewardPoints,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserAccountProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return UserAccountProfileInclude._(authUser: authUser);
  }

  static UserAccountProfileIncludeList includeList({
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    UserAccountProfileInclude? include,
  }) {
    return UserAccountProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserAccountProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedUserAccountProfile$authUser();
}

class _UserAccountProfileImpl extends UserAccountProfile {
  _UserAccountProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String email,
    required String phone,
    _ie50qh8w.UserRole? role,
    String? photoUrl,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         email: email,
         phone: phone,
         role: role,
         photoUrl: photoUrl,
         reliabilityScore: reliabilityScore,
         completedRidesCount: completedRidesCount,
         cancelledRidesCount: cancelledRidesCount,
         noShowCount: noShowCount,
         rewardPoints: rewardPoints,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserAccountProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserAccountProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedUserAccountProfile$authUser(),
    String? fullName,
    String? email,
    String? phone,
    _ie50qh8w.UserRole? role,
    Object? photoUrl = _Undefined,
    int? reliabilityScore,
    int? completedRidesCount,
    int? cancelledRidesCount,
    int? noShowCount,
    int? rewardPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserAccountProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      completedRidesCount: completedRidesCount ?? this.completedRidesCount,
      cancelledRidesCount: cancelledRidesCount ?? this.cancelledRidesCount,
      noShowCount: noShowCount ?? this.noShowCount,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserAccountProfileUpdateTable
    extends _is.UpdateTable<UserAccountProfileTable> {
  UserAccountProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<_ie50qh8w.UserRole, _ie50qh8w.UserRole> role(
    _ie50qh8w.UserRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<int, int> reliabilityScore(int value) => _is.ColumnValue(
    table.reliabilityScore,
    value,
  );

  _is.ColumnValue<int, int> completedRidesCount(int value) => _is.ColumnValue(
    table.completedRidesCount,
    value,
  );

  _is.ColumnValue<int, int> cancelledRidesCount(int value) => _is.ColumnValue(
    table.cancelledRidesCount,
    value,
  );

  _is.ColumnValue<int, int> noShowCount(int value) => _is.ColumnValue(
    table.noShowCount,
    value,
  );

  _is.ColumnValue<int, int> rewardPoints(int value) => _is.ColumnValue(
    table.rewardPoints,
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

class UserAccountProfileTable extends _is.Table<int?> {
  UserAccountProfileTable({super.tableRelation})
    : super(tableName: 'user_account_profile') {
    updateTable = UserAccountProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    reliabilityScore = _is.ColumnInt(
      'reliabilityScore',
      this,
      hasDefault: true,
    );
    completedRidesCount = _is.ColumnInt(
      'completedRidesCount',
      this,
      hasDefault: true,
    );
    cancelledRidesCount = _is.ColumnInt(
      'cancelledRidesCount',
      this,
      hasDefault: true,
    );
    noShowCount = _is.ColumnInt(
      'noShowCount',
      this,
      hasDefault: true,
    );
    rewardPoints = _is.ColumnInt(
      'rewardPoints',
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

  late final UserAccountProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// The [AuthUser] this TrackShowX profile belongs to.
  _iacs.AuthUserTable? _authUser;

  /// User's full display name.
  late final _is.ColumnString fullName;

  /// Normalized (lowercased) unique email address.
  late final _is.ColumnString email;

  /// User's phone number.
  late final _is.ColumnString phone;

  /// Primary TrackShowX role (driver or passenger).
  late final _is.ColumnEnum<_ie50qh8w.UserRole> role;

  /// Optional profile photo URL.
  late final _is.ColumnString photoUrl;

  /// Persisted reliability score (0–100).
  late final _is.ColumnInt reliabilityScore;

  /// Total completed rides.
  late final _is.ColumnInt completedRidesCount;

  /// Total cancelled rides.
  late final _is.ColumnInt cancelledRidesCount;

  /// Total no-show incidents.
  late final _is.ColumnInt noShowCount;

  /// Accumulated TrackShowX reward points.
  late final _is.ColumnInt rewardPoints;

  /// Timestamp when the profile was created.
  late final _is.ColumnDateTime createdAt;

  /// Timestamp when the profile was last updated.
  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: UserAccountProfile.t.authUserId,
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
    fullName,
    email,
    phone,
    role,
    photoUrl,
    reliabilityScore,
    completedRidesCount,
    cancelledRidesCount,
    noShowCount,
    rewardPoints,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class UserAccountProfileInclude extends _is.IncludeObject {
  UserAccountProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => UserAccountProfile.t;
}

class UserAccountProfileIncludeList extends _is.IncludeList {
  UserAccountProfileIncludeList._({
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserAccountProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserAccountProfile.t;
}

class UserAccountProfileRepository {
  const UserAccountProfileRepository._();

  final attachRow = const UserAccountProfileAttachRowRepository._();

  /// Returns a list of [UserAccountProfile]s matching the given query parameters.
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
  Future<List<UserAccountProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    _is.Transaction? transaction,
    UserAccountProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserAccountProfile>(
      where: where?.call(UserAccountProfile.t),
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserAccountProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserAccountProfile.t`.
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
  _ida.Stream<List<UserAccountProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    UserAccountProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserAccountProfile>(
      where: where?.call(UserAccountProfile.t),
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserAccountProfile] matching the given query parameters.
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
  Future<UserAccountProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    _is.Transaction? transaction,
    UserAccountProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserAccountProfile>(
      where: where?.call(UserAccountProfile.t),
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserAccountProfile] by its [id] or null if no such row exists.
  Future<UserAccountProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    UserAccountProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserAccountProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserAccountProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [UserAccountProfile]s will have their `id` fields set.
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
  Future<List<UserAccountProfile>> insert(
    _is.DatabaseSession session,
    List<UserAccountProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserAccountProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserAccountProfile] and returns the inserted row.
  ///
  /// The returned [UserAccountProfile] will have its `id` field set.
  Future<UserAccountProfile> insertRow(
    _is.DatabaseSession session,
    UserAccountProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserAccountProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserAccountProfile]s in the list and returns the resulting rows.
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
  /// The returned [UserAccountProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAccountProfile>> upsert(
    _is.DatabaseSession session,
    List<UserAccountProfile> rows, {
    required _is.ColumnSelections<UserAccountProfileTable> conflictColumns,
    _is.ColumnSelections<UserAccountProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAccountProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserAccountProfile>(
      rows,
      conflictColumns: conflictColumns(UserAccountProfile.t),
      updateColumns: updateColumns?.call(UserAccountProfile.t),
      updateWhere: updateWhere?.call(UserAccountProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserAccountProfile] and returns the resulting row.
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
  /// The returned [UserAccountProfile] will have its `id` field set.
  Future<UserAccountProfile?> upsertRow(
    _is.DatabaseSession session,
    UserAccountProfile row, {
    required _is.ColumnSelections<UserAccountProfileTable> conflictColumns,
    _is.ColumnSelections<UserAccountProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAccountProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserAccountProfile>(
      row,
      conflictColumns: conflictColumns(UserAccountProfile.t),
      updateColumns: updateColumns?.call(UserAccountProfile.t),
      updateWhere: updateWhere?.call(UserAccountProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserAccountProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAccountProfile>> update(
    _is.DatabaseSession session,
    List<UserAccountProfile> rows, {
    _is.ColumnSelections<UserAccountProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserAccountProfile>(
      rows,
      columns: columns?.call(UserAccountProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserAccountProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserAccountProfile> updateRow(
    _is.DatabaseSession session,
    UserAccountProfile row, {
    _is.ColumnSelections<UserAccountProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserAccountProfile>(
      row,
      columns: columns?.call(UserAccountProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserAccountProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserAccountProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserAccountProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserAccountProfile>(
      id,
      columnValues: columnValues(UserAccountProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserAccountProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAccountProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserAccountProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<UserAccountProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserAccountProfile>(
      columnValues: columnValues(UserAccountProfile.t.updateTable),
      where: where(UserAccountProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserAccountProfile]s in the list and returns the deleted rows.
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
  Future<List<UserAccountProfile>> delete(
    _is.DatabaseSession session,
    List<UserAccountProfile> rows, {
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserAccountProfile>(
      rows,
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserAccountProfile].
  Future<UserAccountProfile> deleteRow(
    _is.DatabaseSession session,
    UserAccountProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserAccountProfile>(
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
  Future<List<UserAccountProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAccountProfileTable> where,
    _is.OrderByBuilder<UserAccountProfileTable>? orderBy,
    _is.OrderByListBuilder<UserAccountProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserAccountProfile>(
      where: where(UserAccountProfile.t),
      orderBy: orderBy?.call(UserAccountProfile.t),
      orderByList: orderByList?.call(UserAccountProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAccountProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserAccountProfile>(
      where: where?.call(UserAccountProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserAccountProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAccountProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserAccountProfile>(
      where: where(UserAccountProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class UserAccountProfileAttachRowRepository {
  const UserAccountProfileAttachRowRepository._();

  /// Creates a relation between the given [UserAccountProfile] and [AuthUser]
  /// by setting the [UserAccountProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    UserAccountProfile userAccountProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (userAccountProfile.id == null) {
      throw ArgumentError.notNull('userAccountProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $userAccountProfile = userAccountProfile.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<UserAccountProfile>(
      $userAccountProfile,
      columns: [UserAccountProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
