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
import '../rides/ride_vehicle_type.dart' as _ir0tyr9s;
import '../trackshowx/booking_status.dart' as _iulzsj5y;

abstract class RideBooking
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideBooking._({
    this.id,
    required this.rideId,
    this.ride,
    required this.passengerAuthUserId,
    this.passengerAuthUser,
    required this.driverAuthUserId,
    this.driverAuthUser,
    required this.passengerName,
    required this.driverName,
    this.driverPhone,
    required this.pickupLocation,
    required this.destination,
    required this.scheduledAt,
    required this.vehicleType,
    this.vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsBooked = seatsBooked ?? 1,
       status = status ?? _iulzsj5y.BookingStatus.confirmed,
       driverReliabilityScore = driverReliabilityScore ?? 100,
       passengerReliabilityScore = passengerReliabilityScore ?? 100,
       isDemoData = isDemoData ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideBooking({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    required _is.UuidValue driverAuthUserId,
    _iacs.AuthUser? driverAuthUser,
    required String passengerName,
    required String driverName,
    String? driverPhone,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideBookingImpl;

  factory RideBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideBooking(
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
      driverName: jsonSerialization['driverName'] as String,
      driverPhone: jsonSerialization['driverPhone'] as String?,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      scheduledAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      vehicleType: _ir0tyr9s.RideVehicleType.fromJson(
        (jsonSerialization['vehicleType'] as String),
      ),
      vehicleDetails: jsonSerialization['vehicleDetails'] as String?,
      seatsBooked: jsonSerialization['seatsBooked'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _iulzsj5y.BookingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      driverReliabilityScore:
          jsonSerialization['driverReliabilityScore'] as int?,
      passengerReliabilityScore:
          jsonSerialization['passengerReliabilityScore'] as int?,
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

  static final t = RideBookingTable();

  static const db = RideBookingRepository._();

  @override
  int? id;

  int rideId;

  _i4zwyplh.Ride? ride;

  _is.UuidValue passengerAuthUserId;

  _iacs.AuthUser? passengerAuthUser;

  _is.UuidValue driverAuthUserId;

  _iacs.AuthUser? driverAuthUser;

  String passengerName;

  String driverName;

  String? driverPhone;

  String pickupLocation;

  String destination;

  DateTime scheduledAt;

  _ir0tyr9s.RideVehicleType vehicleType;

  String? vehicleDetails;

  int seatsBooked;

  _iulzsj5y.BookingStatus status;

  int driverReliabilityScore;

  int passengerReliabilityScore;

  bool isDemoData;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideBooking copyWith({
    int? id,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideBooking$ride(),
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    _is.UuidValue? driverAuthUserId,
    _iacs.AuthUser? driverAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    String? passengerName,
    String? driverName,
    String? driverPhone,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJson(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      'driverName': driverName,
      if (driverPhone != null) 'driverPhone': driverPhone,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'seatsBooked': seatsBooked,
      'status': status.toJson(),
      'driverReliabilityScore': driverReliabilityScore,
      'passengerReliabilityScore': passengerReliabilityScore,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (ride != null) 'ride': ride?.toJsonForProtocol(),
      'passengerAuthUserId': passengerAuthUserId.toJson(),
      if (passengerAuthUser != null)
        'passengerAuthUser': passengerAuthUser?.toJson(),
      'driverAuthUserId': driverAuthUserId.toJson(),
      if (driverAuthUser != null) 'driverAuthUser': driverAuthUser?.toJson(),
      'passengerName': passengerName,
      'driverName': driverName,
      if (driverPhone != null) 'driverPhone': driverPhone,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'scheduledAt': scheduledAt.toJson(),
      'vehicleType': vehicleType.toJson(),
      if (vehicleDetails != null) 'vehicleDetails': vehicleDetails,
      'seatsBooked': seatsBooked,
      'status': status.toJson(),
      'driverReliabilityScore': driverReliabilityScore,
      'passengerReliabilityScore': passengerReliabilityScore,
      'isDemoData': isDemoData,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideBookingInclude include({
    _i4zwyplh.RideInclude? ride,
    _iacs.AuthUserInclude? passengerAuthUser,
    _iacs.AuthUserInclude? driverAuthUser,
  }) {
    return RideBookingInclude._(
      ride: ride,
      passengerAuthUser: passengerAuthUser,
      driverAuthUser: driverAuthUser,
    );
  }

  static RideBookingIncludeList includeList({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    RideBookingInclude? include,
  }) {
    return RideBookingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRideBooking$ride extends _is.UndefinedSentinel
    implements _i4zwyplh.Ride {
  const _UndefinedRideBooking$ride();
}

class _UndefinedRideBooking$passengerAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRideBooking$passengerAuthUser();
}

class _RideBookingImpl extends RideBooking {
  _RideBookingImpl({
    int? id,
    required int rideId,
    _i4zwyplh.Ride? ride,
    required _is.UuidValue passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser,
    required _is.UuidValue driverAuthUserId,
    _iacs.AuthUser? driverAuthUser,
    required String passengerName,
    required String driverName,
    String? driverPhone,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required _ir0tyr9s.RideVehicleType vehicleType,
    String? vehicleDetails,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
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
         driverName: driverName,
         driverPhone: driverPhone,
         pickupLocation: pickupLocation,
         destination: destination,
         scheduledAt: scheduledAt,
         vehicleType: vehicleType,
         vehicleDetails: vehicleDetails,
         seatsBooked: seatsBooked,
         status: status,
         driverReliabilityScore: driverReliabilityScore,
         passengerReliabilityScore: passengerReliabilityScore,
         isDemoData: isDemoData,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideBooking copyWith({
    Object? id = _Undefined,
    int? rideId,
    _i4zwyplh.Ride? ride = const _UndefinedRideBooking$ride(),
    _is.UuidValue? passengerAuthUserId,
    _iacs.AuthUser? passengerAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    _is.UuidValue? driverAuthUserId,
    _iacs.AuthUser? driverAuthUser =
        const _UndefinedRideBooking$passengerAuthUser(),
    String? passengerName,
    String? driverName,
    Object? driverPhone = _Undefined,
    String? pickupLocation,
    String? destination,
    DateTime? scheduledAt,
    _ir0tyr9s.RideVehicleType? vehicleType,
    Object? vehicleDetails = _Undefined,
    int? seatsBooked,
    _iulzsj5y.BookingStatus? status,
    int? driverReliabilityScore,
    int? passengerReliabilityScore,
    bool? isDemoData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideBooking(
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
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone is String? ? driverPhone : this.driverPhone,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleDetails: vehicleDetails is String?
          ? vehicleDetails
          : this.vehicleDetails,
      seatsBooked: seatsBooked ?? this.seatsBooked,
      status: status ?? this.status,
      driverReliabilityScore:
          driverReliabilityScore ?? this.driverReliabilityScore,
      passengerReliabilityScore:
          passengerReliabilityScore ?? this.passengerReliabilityScore,
      isDemoData: isDemoData ?? this.isDemoData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideBookingUpdateTable extends _is.UpdateTable<RideBookingTable> {
  RideBookingUpdateTable(super.table);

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

  _is.ColumnValue<String, String> driverName(String value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<String, String> driverPhone(String? value) => _is.ColumnValue(
    table.driverPhone,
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

  _is.ColumnValue<int, int> seatsBooked(int value) => _is.ColumnValue(
    table.seatsBooked,
    value,
  );

  _is.ColumnValue<_iulzsj5y.BookingStatus, _iulzsj5y.BookingStatus> status(
    _iulzsj5y.BookingStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> driverReliabilityScore(int value) =>
      _is.ColumnValue(
        table.driverReliabilityScore,
        value,
      );

  _is.ColumnValue<int, int> passengerReliabilityScore(int value) =>
      _is.ColumnValue(
        table.passengerReliabilityScore,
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

class RideBookingTable extends _is.Table<int?> {
  RideBookingTable({super.tableRelation}) : super(tableName: 'ride_booking') {
    updateTable = RideBookingUpdateTable(this);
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
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    driverPhone = _is.ColumnString(
      'driverPhone',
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
    seatsBooked = _is.ColumnInt(
      'seatsBooked',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    driverReliabilityScore = _is.ColumnInt(
      'driverReliabilityScore',
      this,
      hasDefault: true,
    );
    passengerReliabilityScore = _is.ColumnInt(
      'passengerReliabilityScore',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideBookingUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  _i4zwyplh.RideTable? _ride;

  late final _is.ColumnUuid passengerAuthUserId;

  _iacs.AuthUserTable? _passengerAuthUser;

  late final _is.ColumnUuid driverAuthUserId;

  _iacs.AuthUserTable? _driverAuthUser;

  late final _is.ColumnString passengerName;

  late final _is.ColumnString driverName;

  late final _is.ColumnString driverPhone;

  late final _is.ColumnString pickupLocation;

  late final _is.ColumnString destination;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnEnum<_ir0tyr9s.RideVehicleType> vehicleType;

  late final _is.ColumnString vehicleDetails;

  late final _is.ColumnInt seatsBooked;

  late final _is.ColumnEnum<_iulzsj5y.BookingStatus> status;

  late final _is.ColumnInt driverReliabilityScore;

  late final _is.ColumnInt passengerReliabilityScore;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _i4zwyplh.RideTable get ride {
    if (_ride != null) return _ride!;
    _ride = _is.createRelationTable(
      relationFieldName: 'ride',
      field: RideBooking.t.rideId,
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
      field: RideBooking.t.passengerAuthUserId,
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
      field: RideBooking.t.driverAuthUserId,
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
    driverName,
    driverPhone,
    pickupLocation,
    destination,
    scheduledAt,
    vehicleType,
    vehicleDetails,
    seatsBooked,
    status,
    driverReliabilityScore,
    passengerReliabilityScore,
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

class RideBookingInclude extends _is.IncludeObject {
  RideBookingInclude._({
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
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingIncludeList extends _is.IncludeList {
  RideBookingIncludeList._({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideBooking.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingRepository {
  const RideBookingRepository._();

  final attachRow = const RideBookingAttachRowRepository._();

  /// Returns a list of [RideBooking]s matching the given query parameters.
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
  Future<List<RideBooking>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    RideBookingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideBooking]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideBooking.t`.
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
  _ida.Stream<List<RideBooking>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    RideBookingInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideBooking] matching the given query parameters.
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
  Future<RideBooking?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    RideBookingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideBooking] by its [id] or null if no such row exists.
  Future<RideBooking?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RideBookingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideBooking>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideBooking]s in the list and returns the inserted rows.
  ///
  /// The returned [RideBooking]s will have their `id` fields set.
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
  Future<List<RideBooking>> insert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideBooking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideBooking] and returns the inserted row.
  ///
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking> insertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideBooking>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideBooking]s in the list and returns the resulting rows.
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
  /// The returned [RideBooking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> upsert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideBooking>(
      rows,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideBooking] and returns the resulting row.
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
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking?> upsertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideBooking>(
      row,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> update(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideBooking>(
      rows,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideBooking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideBooking> updateRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideBooking>(
      row,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideBooking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideBooking?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideBooking>(
      id,
      columnValues: columnValues(RideBooking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideBooking>(
      columnValues: columnValues(RideBooking.t.updateTable),
      where: where(RideBooking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideBooking]s in the list and returns the deleted rows.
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
  Future<List<RideBooking>> delete(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideBooking>(
      rows,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideBooking].
  Future<RideBooking> deleteRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideBooking>(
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
  Future<List<RideBooking>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideBooking>(
      where: where(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideBooking>(
      where: where?.call(RideBooking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideBooking] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideBooking>(
      where: where(RideBooking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RideBookingAttachRowRepository {
  const RideBookingAttachRowRepository._();

  /// Creates a relation between the given [RideBooking] and [Ride]
  /// by setting the [RideBooking]'s foreign key `rideId` to refer to the [Ride].
  Future<void> ride(
    _is.DatabaseSession session,
    RideBooking rideBooking,
    _i4zwyplh.Ride ride, {
    _is.Transaction? transaction,
  }) async {
    if (rideBooking.id == null) {
      throw ArgumentError.notNull('rideBooking.id');
    }
    if (ride.id == null) {
      throw ArgumentError.notNull('ride.id');
    }

    var $rideBooking = rideBooking.copyWith(rideId: ride.id);
    await session.db.updateRow<RideBooking>(
      $rideBooking,
      columns: [RideBooking.t.rideId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RideBooking] and [AuthUser]
  /// by setting the [RideBooking]'s foreign key `passengerAuthUserId` to refer to the [AuthUser].
  Future<void> passengerAuthUser(
    _is.DatabaseSession session,
    RideBooking rideBooking,
    _iacs.AuthUser passengerAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (rideBooking.id == null) {
      throw ArgumentError.notNull('rideBooking.id');
    }
    if (passengerAuthUser.id == null) {
      throw ArgumentError.notNull('passengerAuthUser.id');
    }

    var $rideBooking = rideBooking.copyWith(
      passengerAuthUserId: passengerAuthUser.id,
    );
    await session.db.updateRow<RideBooking>(
      $rideBooking,
      columns: [RideBooking.t.passengerAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RideBooking] and [AuthUser]
  /// by setting the [RideBooking]'s foreign key `driverAuthUserId` to refer to the [AuthUser].
  Future<void> driverAuthUser(
    _is.DatabaseSession session,
    RideBooking rideBooking,
    _iacs.AuthUser driverAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (rideBooking.id == null) {
      throw ArgumentError.notNull('rideBooking.id');
    }
    if (driverAuthUser.id == null) {
      throw ArgumentError.notNull('driverAuthUser.id');
    }

    var $rideBooking = rideBooking.copyWith(
      driverAuthUserId: driverAuthUser.id,
    );
    await session.db.updateRow<RideBooking>(
      $rideBooking,
      columns: [RideBooking.t.driverAuthUserId],
      transaction: transaction,
    );
  }
}
