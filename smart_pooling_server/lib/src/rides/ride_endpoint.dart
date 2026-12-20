import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'dashboard_endpoint.dart';

/// Authenticated ride management endpoints for Smart Pooling.
class RideEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns all rides owned by the signed-in user, newest first.
  Future<List<Ride>> listMyRides(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    return Ride.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.scheduledAt.desc(),
      limit: 100,
    );
  }

  /// Searches upcoming rides that can be joined.
  ///
  /// Returns real offered rides from other users matching [query] and
  /// [vehicleType].
  Future<List<Ride>> findRides(
    Session session, {
    String? query,
    RideVehicleType? vehicleType,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final cutoff = DateTime.now().toUtc().subtract(const Duration(hours: 1));
    final trimmedQuery = (query ?? '').trim();

    return Ride.db.find(
      session,
      where: (t) {
        var expr =
            t.authUserId.notEquals(authUserId) &
            t.role.equals(RideRole.driver) &
            t.status.notEquals(RideStatus.cancelled) &
            t.status.notEquals(RideStatus.completed) &
            (t.seatsAvailable > 0) &
            (t.scheduledAt > cutoff);

        if (vehicleType != null) {
          expr = expr & t.vehicleType.equals(vehicleType);
        }
        if (trimmedQuery.isNotEmpty) {
          final pattern = '%$trimmedQuery%';
          expr =
              expr &
              (t.pickupLocation.ilike(pattern) |
                  t.destination.ilike(pattern) |
                  t.partnerName.ilike(pattern));
        }
        return expr;
      },
      orderBy: (t) => t.scheduledAt,
      limit: 50,
    );
  }

  /// Creates a new offered ride (driver role) owned by the authenticated user.
  Future<Ride> offerRide(
    Session session, {
    required RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required int seatsAvailable,
    String? vehicleDetails,
    double? estimatedFare,
    String? notes,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final pickup = _validateLocation(
      pickupLocation,
      'pickupLocation',
      'Pickup',
    );
    final dropoff = _validateLocation(
      destination,
      'destination',
      'Destination',
    );
    final maxSeats = vehicleType == RideVehicleType.bike ? 1 : 6;
    if (seatsAvailable < 1 || seatsAvailable > maxSeats) {
      throw RideException(
        field: 'seatsAvailable',
        message: vehicleType == RideVehicleType.bike
            ? 'Bike pooling supports 1 pillion seat.'
            : 'Choose between 1 and 6 seats for car pooling.',
      );
    }
    if (estimatedFare != null && (estimatedFare < 0 || estimatedFare > 10000)) {
      throw RideException(
        field: 'estimatedFare',
        message: 'Enter a valid fare amount.',
      );
    }

    final scheduledUtc = scheduledAt.toUtc();
    if (scheduledUtc.isBefore(
      DateTime.now().toUtc().subtract(const Duration(minutes: 15)),
    )) {
      throw RideException(
        field: 'scheduledAt',
        message: 'Scheduled time must be in the future.',
      );
    }

    final profile = await ensureUserProfile(session, authUserId);
    final now = DateTime.now().toUtc();
    final safeNotes = (notes ?? '').trim();
    final safeVehicle = (vehicleDetails ?? '').trim();

    return session.db.transaction((tx) async {
      final ride = await Ride.db.insertRow(
        session,
        Ride(
          authUserId: authUserId,
          vehicleType: vehicleType,
          role: RideRole.driver,
          status: RideStatus.confirmed,
          pickupLocation: pickup,
          destination: dropoff,
          scheduledAt: scheduledUtc,
          partnerName: profile.fullName,
          partnerPhone: profile.phone.isNotEmpty ? profile.phone : null,
          seatsAvailable: seatsAvailable,
          totalSeats: seatsAvailable,
          vehicleDetails: safeVehicle.isNotEmpty ? safeVehicle : null,
          driverReliabilityScore: profile.reliabilityScore,
          estimatedFare: estimatedFare,
          notes: safeNotes.isNotEmpty ? safeNotes : null,
          isDemoData: false,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: authUserId,
          title: 'Ride offer published',
          body:
              '${vehicleType == RideVehicleType.car ? 'Car' : 'Bike'} pool from $pickup to $dropoff is live with $seatsAvailable seat(s).',
          category: 'ride',
          isRead: false,
          isDemoData: false,
          createdAt: now,
        ),
        transaction: tx,
      );

      return ride;
    });
  }

  /// Creates a ride request (rider role) owned by the authenticated user.
  Future<Ride> requestRide(
    Session session, {
    required RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    double? estimatedFare,
    String? notes,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final pickup = _validateLocation(
      pickupLocation,
      'pickupLocation',
      'Pickup',
    );
    final dropoff = _validateLocation(
      destination,
      'destination',
      'Destination',
    );
    final partner = partnerName.trim();
    if (partner.length < 2) {
      throw RideException(
        field: 'partnerName',
        message: 'Enter a valid partner or preferred host name.',
      );
    }

    final scheduledUtc = scheduledAt.toUtc();
    if (scheduledUtc.isBefore(
      DateTime.now().toUtc().subtract(const Duration(minutes: 15)),
    )) {
      throw RideException(
        field: 'scheduledAt',
        message: 'Scheduled time must be in the future.',
      );
    }

    final now = DateTime.now().toUtc();
    final safePhone = (partnerPhone ?? '').trim();
    final safeNotes = (notes ?? '').trim();

    return session.db.transaction((tx) async {
      final ride = await Ride.db.insertRow(
        session,
        Ride(
          authUserId: authUserId,
          vehicleType: vehicleType,
          role: RideRole.rider,
          status: RideStatus.pending,
          pickupLocation: pickup,
          destination: dropoff,
          scheduledAt: scheduledUtc,
          partnerName: partner,
          partnerPhone: safePhone.isNotEmpty ? safePhone : null,
          seatsAvailable: 1,
          estimatedFare: estimatedFare,
          notes: safeNotes.isNotEmpty ? safeNotes : null,
          isDemoData: false,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: authUserId,
          title: 'Ride request submitted',
          body: 'Request from $pickup to $dropoff is awaiting confirmation.',
          category: 'ride',
          isRead: false,
          isDemoData: false,
          createdAt: now,
        ),
        transaction: tx,
      );

      return ride;
    });
  }

  /// Books a seat on another user's offered ride inside a transaction.
  Future<Ride> joinRide(Session session, int offeredRideId) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await ensureUserProfile(session, authUserId);
    final now = DateTime.now().toUtc();

    return session.db.transaction((tx) async {
      final offered = await Ride.db.findById(
        session,
        offeredRideId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (offered == null || offered.status == RideStatus.cancelled) {
        throw RideException(message: 'This ride is no longer available.');
      }
      if (offered.authUserId == authUserId) {
        throw RideException(message: 'You cannot join your own offered ride.');
      }
      if (offered.seatsAvailable < 1) {
        throw RideException(message: 'No seats are left on this ride.');
      }

      offered.seatsAvailable -= 1;
      offered.updatedAt = now;
      await Ride.db.updateRow(session, offered, transaction: tx);

      final riderCopy = await Ride.db.insertRow(
        session,
        Ride(
          authUserId: authUserId,
          vehicleType: offered.vehicleType,
          role: RideRole.rider,
          status: RideStatus.confirmed,
          pickupLocation: offered.pickupLocation,
          destination: offered.destination,
          scheduledAt: offered.scheduledAt,
          partnerName: offered.partnerName,
          partnerPhone: offered.partnerPhone,
          seatsAvailable: 1,
          estimatedFare: offered.estimatedFare,
          notes: offered.notes,
          isDemoData: offered.isDemoData,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AppNotification.db.insert(
        session,
        [
          AppNotification(
            authUserId: authUserId,
            title: 'Seat confirmed',
            body:
                'You joined ${offered.partnerName}\'s ride from ${offered.pickupLocation} to ${offered.destination}.',
            category: 'ride',
            isRead: false,
            isDemoData: offered.isDemoData,
            createdAt: now,
          ),
          AppNotification(
            authUserId: offered.authUserId,
            title: 'New co-rider joined',
            body:
                '${profile.fullName} booked a seat on your ride to ${offered.destination}.',
            category: 'ride',
            isRead: false,
            isDemoData: offered.isDemoData,
            createdAt: now,
          ),
        ],
        transaction: tx,
      );

      return riderCopy;
    });
  }

  /// Updates the status of a ride owned by the signed-in user.
  Future<Ride> updateRideStatus(
    Session session, {
    required int rideId,
    required RideStatus status,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.authUserId != authUserId) {
      throw RideException(message: 'Ride not found.');
    }

    final now = DateTime.now().toUtc();
    ride.status = status;
    ride.updatedAt = now;

    return session.db.transaction((tx) async {
      final updated = await Ride.db.updateRow(session, ride, transaction: tx);
      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: authUserId,
          title: 'Ride ${_statusLabel(status).toLowerCase()}',
          body:
              '${ride.pickupLocation} → ${ride.destination} is now ${_statusLabel(status)}.',
          category:
              status == RideStatus.cancelled || status == RideStatus.completed
              ? 'reliability'
              : 'ride',
          isRead: false,
          isDemoData: ride.isDemoData,
          createdAt: now,
        ),
        transaction: tx,
      );
      return updated;
    });
  }

  /// Deletes a ride owned by the signed-in user.
  Future<void> deleteRide(Session session, int rideId) async {
    final authUserId = session.authenticated!.authUserId;
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.authUserId != authUserId) {
      throw RideException(message: 'Ride not found.');
    }
    await Ride.db.deleteRow(session, ride);
  }

  String _validateLocation(String value, String field, String label) {
    final trimmed = value.trim();
    if (trimmed.length < 3 || trimmed.length > 120) {
      throw RideException(
        field: field,
        message: '$label location must be between 3 and 120 characters.',
      );
    }
    return trimmed;
  }

  String _statusLabel(RideStatus status) => switch (status) {
    RideStatus.confirmed => 'Confirmed',
    RideStatus.pending => 'Pending',
    RideStatus.cancelled => 'Cancelled',
    RideStatus.completed => 'Completed',
  };
}
