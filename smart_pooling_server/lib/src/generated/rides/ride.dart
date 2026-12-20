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
import '../rides/ride_role.dart' as _i6y90kpn;
import '../rides/ride_status.dart' as _i8curxbw;
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;

abstract class Ride implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Ride._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.vehicleType,
    required this.role,
    required this.status,
    required this.pickupLocation,
    required this.destination,
    required this.scheduledAt,
    required this.partnerName,
    this.partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    this.vehicleDetails,
    int? driverReliabilityScore,
    this.sourceRideId,
    this.estimatedFare,
    this.notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsAvailable = seatsAvailable ?? 1,
       totalSeats = totalSeats ?? 1,
       driverReliabilityScore = driverReliabilityScore ?? 100,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Ride({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _ir0tyr9s.RideVehicleType vehicleType,
    required _i6y90kpn.RideRole role,
    required _i8curxbw.RideStatus status,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i5qhe1rr.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      role: _i6y90kpn.RideRole.fromJson((jsonSerialization['role'] as String)),
      status: _i8curxbw.RideStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      partnerName: jsonSerialization['partnerName'] as String,
      partnerPhone: jsonSerialization['partnerPhone'] as String?,
      seatsAvailable: jsonSerialization['seatsAvailable'] as int?,
      totalSeats: jsonSerialization['totalSeats'] as int?,
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      driverReliabilityScore:
          jsonSerialization['driverReliabilityScore'] as int?,
      sourceRideId: jsonSerialization['sourceRideId'] as int?,
      estimatedFare: (jsonSerialization['estimatedFare'] as num?)?.toDouble(),
      notes: jsonSerialization['notes'] as String?,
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

  static final t = RideTable();

  static const db = RideRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  /// The [AuthUser] who owns this ride record.
  _iacs.AuthUser? authUser;

  /// Car or bike pooling.
  _ir0tyr9s.RideVehicleType vehicleType;

  /// Whether the user is riding or offering (driving).
  _i6y90kpn.RideRole role;

  /// Current lifecycle status of the ride.
  _i8curxbw.RideStatus status;

  /// Pickup location name or address.
  String pickupLocation;

  /// Destination name or address.
  String destination;

  /// Scheduled date and time (UTC).
  DateTime scheduledAt;

  /// Ride partner's display name.
  String partnerName;

  /// Optional contact phone number for the partner.
  String? partnerPhone;

  /// Available seats (for offered rides) or seats reserved.
  int seatsAvailable;

  /// Original total seats configured when creating the ride.
  int totalSeats;

  /// Vehicle make, model, color, or registration plate.
  String? vehicleDetails;

  /// Driver's reliability score snapshot (0–100).
  int driverReliabilityScore;

  /// Optional link to the driver's offered ride ID (for passenger copies).
  int? sourceRideId;

  /// Optional estimated cost per seat.
  double? estimatedFare;

  /// Optional trip notes or meeting instructions.
  String? notes;

  /// True when inserted explicitly as sample/demo data.
  bool isDemoData;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ride copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedRide$authUser(),
    _ir0tyr9s.RideVehicleType? vehicleType,
    _i6y90kpn.RideRole? role,
    _i8curxbw.RideStatus? status,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    String? partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'vehicleType': vehicleType.toJson(),
      'role': role.toJson(),
      'status': status.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'partnerName': partnerName,
      if (partnerPhone != null) 'partnerPhone': partnerPhone,
      'seatsAvailable': seatsAvailable,
      'totalSeats': totalSeats,
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'driverReliabilityScore': driverReliabilityScore,
      if (sourceRideId != null) 'sourceRideId': sourceRideId,
      if (estimatedFare != null) 'estimatedFare': estimatedFare,
      if (notes != null) 'notes': notes,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'vehicleType': vehicleType.toJson(),
      'role': role.toJson(),
      'status': status.toJson(),
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'partnerName': partnerName,
      if (partnerPhone != null) 'partnerPhone': partnerPhone,
      'seatsAvailable': seatsAvailable,
      'totalSeats': totalSeats,
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'driverReliabilityScore': driverReliabilityScore,
      if (sourceRideId != null) 'sourceRideId': sourceRideId,
      if (estimatedFare != null) 'estimatedFare': estimatedFare,
      if (notes != null) 'notes': notes,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideInclude include({_iacs.AuthUserInclude? authUser}) {
    return RideInclude._(authUser: authUser);
  }

  static RideIncludeList includeList({
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    RideInclude? include,
  }) {
    return RideIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRide$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRide$authUser();
}

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _ir0tyr9s.RideVehicleType vehicleType,
    required _i6y90kpn.RideRole role,
    required _i8curxbw.RideStatus status,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    int? seatsAvailable,
    int? totalSeats,
    String? vehicleDetails,
    int? driverReliabilityScore,
    int? sourceRideId,
    double? estimatedFare,
    String? notes,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         vehicleType: vehicleType,
         role: role,
         status: status,
         pickupLocation: pickupLocation,
         destination: destination,
         scheduledAt: scheduledAt,
         partnerName: partnerName,
         partnerPhone: partnerPhone,
         seatsAvailable: seatsAvailable,
         totalSeats: totalSeats,
         vehicleDetails: vehicleDetails,
         driverReliabilityScore: driverReliabilityScore,
         sourceRideId: sourceRideId,
         estimatedFare: estimatedFare,
         notes: notes,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedRide$authUser(),
    _ir0tyr9s.RideVehicleType? vehicleType,
    _i6y90kpn.RideRole? role,
    _i8curxbw.RideStatus? status,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    String? partnerName,
    Object? partnerPhone = _Undefined,
    int? seatsAvailable,
    int? totalSeats,
    Object? vehicleDetails = _Undefined,
    int? driverReliabilityScore,
    Object? sourceRideId = _Undefined,
    Object? estimatedFare = _Undefined,
    Object? notes = _Undefined,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      vehicleType: vehicleType ?? this.vehicleType,
      role: role ?? this.role,
      status: status ?? this.status,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      partnerName: partnerName ?? this.partnerName,
      partnerPhone: partnerPhone is String? ? partnerPhone : this.partnerPhone,
      seatsAvailable: seatsAvailable ?? this.seatsAvailable,
      totalSeats: totalSeats ?? this.totalSeats,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      driverReliabilityScore:
          driverReliabilityScore ?? this.driverReliabilityScore,
      sourceRideId: sourceRideId is int? ? sourceRideId : this.sourceRideId,
      estimatedFare: estimatedFare is double?
          ? estimatedFare
          : this.estimatedFare,
      notes: notes is String? ? notes : this.notes,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideUpdateTable extends _is.UpdateTable<RideTable> {
  RideUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_ir0tyr9s.RideVehicleType, _ir0tyr9s.RideVehicleType>
  vehicleType(_ir0tyr9s.RideVehicleType value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<_i6y90kpn.RideRole, _i6y90kpn.RideRole> role(
    _i6y90kpn.RideRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<_i8curxbw.RideStatus, _i8curxbw.RideStatus> status(
    _i8curxbw.RideStatus value,
  ) => _is.ColumnValue(
    table.status,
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

  _is.ColumnValue<String, String> partnerName(String value) => _is.ColumnValue(
    table.partnerName,
    value,
  );

  _is.ColumnValue<String, String> partnerPhone(String? value) =>
      _is.ColumnValue(
        table.partnerPhone,
        value,
      );

  _is.ColumnValue<int, int> seatsAvailable(int value) => _is.ColumnValue(
    table.seatsAvailable,
    value,
  );

  _is.ColumnValue<int, int> totalSeats(int value) => _is.ColumnValue(
    table.totalSeats,
    value,
  );

  _is.ColumnValue<String, String> vehicleDetails(String? value) =>
      _is.ColumnValue(
        table.vehicleDetails,
        value,
      );

  _is.ColumnValue<int, int> driverReliabilityScore(int value) =>
      _is.ColumnValue(
        table.driverReliabilityScore,
        value,
      );

  _is.ColumnValue<int, int> sourceRideId(int? value) => _is.ColumnValue(
    table.sourceRideId,
    value,
  );

  _is.ColumnValue<double, double> estimatedFare(double? value) =>
      _is.ColumnValue(
        table.estimatedFare,
        value,
      );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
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

class RideTable extends _is.Table<int?> {
  RideTable({super.tableRelation}) : super(tableName: 'ride') {
    updateTable = RideUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    vehicleType = _is.ColumnEnum(
      'vehicleType',
      this,
      _is.EnumSerialization.byName,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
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
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    partnerName = _is.ColumnString(
      'partnerName',
      this,
    );
    partnerPhone = _is.ColumnString(
      'partnerPhone',
      this,
    );
    seatsAvailable = _is.ColumnInt(
      'seatsAvailable',
      this,
      hasDefault: true,
    );
    totalSeats = _is.ColumnInt(
      'totalSeats',
      this,
      hasDefault: true,
    );
    vehicleDetails = _is.ColumnString(
      'vehicleDetails',
      this,
    );
    driverReliabilityScore = _is.ColumnInt(
      'driverReliabilityScore',
      this,
      hasDefault: true,
    );
    sourceRideId = _is.ColumnInt(
      'sourceRideId',
      this,
    );
    estimatedFare = _is.ColumnDouble(
      'estimatedFare',
      this,
    );
    notes = _is.ColumnString(
      'notes',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// The [AuthUser] who owns this ride record.
  _iacs.AuthUserTable? _authUser;

  /// Car or bike pooling.
  late final _is.ColumnEnum<_ir0tyr9s.RideVehicleType> vehicleType;

  /// Whether the user is riding or offering (driving).
  late final _is.ColumnEnum<_i6y90kpn.RideRole> role;

  /// Current lifecycle status of the ride.
  late final _is.ColumnEnum<_i8curxbw.RideStatus> status;

  /// Pickup location name or address.
  late final _is.ColumnString pickupLocation;

  /// Destination name or address.
  late final _is.ColumnString destination;

  /// Scheduled date and time (UTC).
  late final _is.ColumnDateTime scheduledAt;

  /// Ride partner's display name.
  late final _is.ColumnString partnerName;

  /// Optional contact phone number for the partner.
  late final _is.ColumnString partnerPhone;

  /// Available seats (for offered rides) or seats reserved.
  late final _is.ColumnInt seatsAvailable;

  /// Original total seats configured when creating the ride.
  late final _is.ColumnInt totalSeats;

  /// Vehicle make, model, color, or registration plate.
  late final _is.ColumnString vehicleDetails;

  /// Driver's reliability score snapshot (0–100).
  late final _is.ColumnInt driverReliabilityScore;

  /// Optional link to the driver's offered ride ID (for passenger copies).
  late final _is.ColumnInt sourceRideId;

  /// Optional estimated cost per seat.
  late final _is.ColumnDouble estimatedFare;

  /// Optional trip notes or meeting instructions.
  late final _is.ColumnString notes;

  /// True when inserted explicitly as sample/demo data.
  late final _is.ColumnBool isDemoData;

  /// Creation timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp (UTC).
  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: Ride.t.authUserId,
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
    vehicleType,
    role,
    status,
    pickupLocation,
    destination,
    scheduledAt,
    partnerName,
    partnerPhone,
    seatsAvailable,
    totalSeats,
    vehicleDetails,
    driverReliabilityScore,
    sourceRideId,
    estimatedFare,
    notes,
    isDemoData,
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

class RideInclude extends _is.IncludeObject {
  RideInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideIncludeList extends _is.IncludeList {
  RideIncludeList._({
    _is.WhereExpressionBuilder<RideTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ride.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideRepository {
  const RideRepository._();

  final attachRow = const RideAttachRowRepository._();

  /// Returns a list of [Ride]s matching the given query parameters.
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
  Future<List<Ride>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    RideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ride]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ride.t`.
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
  _ida.Stream<List<Ride>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    RideInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ride] matching the given query parameters.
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
  Future<Ride?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    RideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ride] by its [id] or null if no such row exists.
  Future<Ride?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RideInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ride>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ride]s in the list and returns the inserted rows.
  ///
  /// The returned [Ride]s will have their `id` fields set.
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
  Future<List<Ride>> insert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ride>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ride] and returns the inserted row.
  ///
  /// The returned [Ride] will have its `id` field set.
  Future<Ride> insertRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ride>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ride]s in the list and returns the resulting rows.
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
  /// The returned [Ride]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> upsert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ride>(
      rows,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ride] and returns the resulting row.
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
  /// The returned [Ride] will have its `id` field set.
  Future<Ride?> upsertRow(
    _is.DatabaseSession session,
    Ride row, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ride>(
      row,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> update(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ride>(
      rows,
      columns: columns?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ride]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ride> updateRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ride>(
      row,
      columns: columns?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ride] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ride?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ride>(
      id,
      columnValues: columnValues(Ride.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ride>(
      columnValues: columnValues(Ride.t.updateTable),
      where: where(Ride.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ride]s in the list and returns the deleted rows.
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
  Future<List<Ride>> delete(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ride>(
      rows,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ride].
  Future<Ride> deleteRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ride>(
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
  Future<List<Ride>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ride>(
      where: where(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ride>(
      where: where?.call(Ride.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ride] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ride>(
      where: where(Ride.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RideAttachRowRepository {
  const RideAttachRowRepository._();

  /// Creates a relation between the given [Ride] and [AuthUser]
  /// by setting the [Ride]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    Ride ride,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (ride.id == null) {
      throw ArgumentError.notNull('ride.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $ride = ride.copyWith(authUserId: authUser.id);
    await session.db.updateRow<Ride>(
      $ride,
      columns: [Ride.t.authUserId],
      transaction: transaction,
    );
  }
}
