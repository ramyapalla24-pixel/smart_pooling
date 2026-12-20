import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../rides/dashboard_endpoint.dart';
import '../rides/reliability_calculator.dart';
import 'backup_matching_engine.dart';
import 'reliability_engine.dart';

/// Core TrackShowX endpoint powering:
/// - Join requests & accept/reject workflow (no duplicates, no overbooking)
/// - Confirmed bookings & cancellations with reliability scoring
/// - Smart Backup Driver Matching (route, timing, seats, reliability)
/// - Group Fallback matching respecting vehicle capacity
/// - Rewards & achievement badges (duplicate-safe)
/// - Controlled Hackathon Jury Demonstration scenarios
class TrackshowxEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // ---------------------------------------------------------------------------
  // JOIN REQUESTS (Passenger -> Driver)
  // ---------------------------------------------------------------------------

  /// Sends a join request for an offered [rideId], preventing duplicates and
  /// overbooking.
  Future<RideJoinRequest> sendJoinRequest(
    Session session, {
    required int rideId,
    int seatsRequested = 1,
    String? message,
  }) async {
    final passengerId = session.authenticated!.authUserId;
    if (seatsRequested < 1 || seatsRequested > 6) {
      throw RideException(
        field: 'seatsRequested',
        message: 'Request between 1 and 6 seats.',
      );
    }

    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.status == RideStatus.cancelled) {
      throw RideException(message: 'This ride is no longer available.');
    }
    if (ride.role != RideRole.driver) {
      throw RideException(
        message: 'You can only request to join offered rides.',
      );
    }
    if (ride.authUserId == passengerId) {
      throw RideException(message: 'You cannot request to join your own ride.');
    }
    if (ride.seatsAvailable < seatsRequested) {
      throw RideException(
        message: 'Only ${ride.seatsAvailable} seat(s) left on this ride.',
      );
    }

    final existingBooking = await RideBooking.db.findFirstRow(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          t.passengerAuthUserId.equals(passengerId) &
          t.status.equals(BookingStatus.confirmed),
    );
    if (existingBooking != null) {
      throw RideException(
        message: 'You already have a confirmed booking for this ride.',
      );
    }

    final existingReq = await RideJoinRequest.db.findFirstRow(
      session,
      where: (t) =>
          t.rideId.equals(rideId) & t.passengerAuthUserId.equals(passengerId),
    );
    if (existingReq != null) {
      if (existingReq.status == JoinRequestStatus.pending) {
        throw RideException(
          message: 'You already sent a join request for this ride.',
        );
      }
      if (existingReq.status == JoinRequestStatus.accepted) {
        throw RideException(
          message: 'Your request for this ride is already accepted.',
        );
      }
      throw RideException(
        message:
            'A previous request exists for this ride (${existingReq.status.name}).',
      );
    }

    final passengerProfile = await ensureUserProfile(session, passengerId);
    final now = DateTime.now().toUtc();
    final safeMsg = (message ?? '').trim();

    return session.db.transaction((tx) async {
      final req = await RideJoinRequest.db.insertRow(
        session,
        RideJoinRequest(
          rideId: rideId,
          passengerAuthUserId: passengerId,
          driverAuthUserId: ride.authUserId,
          passengerName: passengerProfile.fullName,
          passengerPhone: passengerProfile.phone.isNotEmpty
              ? passengerProfile.phone
              : null,
          passengerReliabilityScore: passengerProfile.reliabilityScore,
          seatsRequested: seatsRequested,
          message: safeMsg.isNotEmpty ? safeMsg : null,
          status: JoinRequestStatus.pending,
          isDemoData: ride.isDemoData,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AppNotification.db.insert(
        session,
        [
          AppNotification(
            authUserId: ride.authUserId,
            title: 'New join request',
            body:
                '${passengerProfile.fullName} (Reliability ${passengerProfile.reliabilityScore}/100) requested $seatsRequested seat(s) for ${ride.pickupLocation} → ${ride.destination}.',
            category: 'ride',
            isRead: false,
            isDemoData: ride.isDemoData,
            createdAt: now,
          ),
          AppNotification(
            authUserId: passengerId,
            title: 'Join request sent',
            body:
                'Your request to join ${ride.partnerName}\'s ride is pending driver approval.',
            category: 'ride',
            isRead: false,
            isDemoData: ride.isDemoData,
            createdAt: now,
          ),
        ],
        transaction: tx,
      );

      return req;
    });
  }

  /// Lists join requests sent to rides owned by the signed-in driver.
  Future<List<RideJoinRequest>> listIncomingRequests(Session session) async {
    final driverId = session.authenticated!.authUserId;
    return RideJoinRequest.db.find(
      session,
      where: (t) => t.driverAuthUserId.equals(driverId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Lists join requests created by the signed-in passenger.
  Future<List<RideJoinRequest>> listMyJoinRequests(Session session) async {
    final passengerId = session.authenticated!.authUserId;
    return RideJoinRequest.db.find(
      session,
      where: (t) => t.passengerAuthUserId.equals(passengerId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Allows a driver to accept or reject a passenger's join request.
  /// Accepting runs inside a locked transaction to guarantee zero overbooking.
  Future<RideJoinRequest> respondToJoinRequest(
    Session session, {
    required int requestId,
    required bool accept,
  }) async {
    final driverId = session.authenticated!.authUserId;
    final now = DateTime.now().toUtc();

    return session.db.transaction((tx) async {
      final req = await RideJoinRequest.db.findById(
        session,
        requestId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (req == null || req.driverAuthUserId != driverId) {
        throw RideException(message: 'Join request not found.');
      }
      if (req.status != JoinRequestStatus.pending) {
        throw RideException(message: 'This request has already been handled.');
      }

      if (!accept) {
        req.status = JoinRequestStatus.rejected;
        req.updatedAt = now;
        final updated = await RideJoinRequest.db.updateRow(
          session,
          req,
          transaction: tx,
        );
        await AppNotification.db.insertRow(
          session,
          AppNotification(
            authUserId: req.passengerAuthUserId,
            title: 'Join request declined',
            body:
                'Your request for ride #${req.rideId} was declined by the driver.',
            category: 'ride',
            isRead: false,
            isDemoData: req.isDemoData,
            createdAt: now,
          ),
          transaction: tx,
        );
        return updated;
      }

      final ride = await Ride.db.findById(
        session,
        req.rideId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (ride == null || ride.status == RideStatus.cancelled) {
        throw RideException(message: 'The ride is no longer available.');
      }
      if (ride.seatsAvailable < req.seatsRequested) {
        throw RideException(
          message: 'Not enough seats left (${ride.seatsAvailable} available).',
        );
      }

      final driverProfile = await ensureUserProfile(session, driverId);

      // Prevent duplicate booking.
      final dup = await RideBooking.db.findFirstRow(
        session,
        where: (t) =>
            t.rideId.equals(req.rideId) &
            t.passengerAuthUserId.equals(req.passengerAuthUserId),
        transaction: tx,
      );
      if (dup != null) {
        throw RideException(
          message: 'This passenger is already booked on this ride.',
        );
      }

      ride.seatsAvailable -= req.seatsRequested;
      ride.updatedAt = now;
      await Ride.db.updateRow(session, ride, transaction: tx);

      req.status = JoinRequestStatus.accepted;
      req.updatedAt = now;
      final updated = await RideJoinRequest.db.updateRow(
        session,
        req,
        transaction: tx,
      );

      await RideBooking.db.insertRow(
        session,
        RideBooking(
          rideId: req.rideId,
          passengerAuthUserId: req.passengerAuthUserId,
          driverAuthUserId: driverId,
          passengerName: req.passengerName,
          driverName: driverProfile.fullName,
          driverPhone: driverProfile.phone.isNotEmpty
              ? driverProfile.phone
              : null,
          pickupLocation: ride.pickupLocation,
          destination: ride.destination,
          scheduledAt: ride.scheduledAt,
          vehicleType: ride.vehicleType,
          vehicleDetails: ride.vehicleDetails,
          seatsBooked: req.seatsRequested,
          status: BookingStatus.confirmed,
          driverReliabilityScore: driverProfile.reliabilityScore,
          passengerReliabilityScore: req.passengerReliabilityScore,
          isDemoData: ride.isDemoData,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      // Create passenger ride copy for seamless My Rides / Dashboard tracking.
      await Ride.db.insertRow(
        session,
        Ride(
          authUserId: req.passengerAuthUserId,
          vehicleType: ride.vehicleType,
          role: RideRole.rider,
          status: RideStatus.confirmed,
          pickupLocation: ride.pickupLocation,
          destination: ride.destination,
          scheduledAt: ride.scheduledAt,
          partnerName: driverProfile.fullName,
          partnerPhone: driverProfile.phone.isNotEmpty
              ? driverProfile.phone
              : null,
          seatsAvailable: req.seatsRequested,
          totalSeats: ride.totalSeats,
          vehicleDetails: ride.vehicleDetails,
          driverReliabilityScore: driverProfile.reliabilityScore,
          sourceRideId: ride.id,
          estimatedFare: ride.estimatedFare,
          notes: ride.notes,
          isDemoData: ride.isDemoData,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AppNotification.db.insert(
        session,
        [
          AppNotification(
            authUserId: req.passengerAuthUserId,
            title: 'Ride confirmed!',
            body:
                '${driverProfile.fullName} accepted your request for ${ride.pickupLocation} → ${ride.destination}.',
            category: 'ride',
            isRead: false,
            isDemoData: ride.isDemoData,
            createdAt: now,
          ),
          AppNotification(
            authUserId: driverId,
            title: 'Booking confirmed',
            body:
                '${req.passengerName} is confirmed for ${req.seatsRequested} seat(s).',
            category: 'ride',
            isRead: false,
            isDemoData: ride.isDemoData,
            createdAt: now,
          ),
        ],
        transaction: tx,
      );

      return updated;
    });
  }

  // ---------------------------------------------------------------------------
  // BOOKINGS, CANCELLATION & ATTENDANCE
  // ---------------------------------------------------------------------------

  /// Lists all bookings involving the signed-in user (as passenger or driver).
  Future<List<RideBooking>> listMyBookings(Session session) async {
    final userId = session.authenticated!.authUserId;
    return RideBooking.db.find(
      session,
      where: (t) =>
          t.passengerAuthUserId.equals(userId) |
          t.driverAuthUserId.equals(userId),
      orderBy: (t) => t.scheduledAt.desc(),
      limit: 100,
    );
  }

  /// Cancels an eligible ride owned by the user, applies deterministic
  /// reliability penalties, records the cancellation, notifies affected
  /// passengers, and triggers Smart Backup Matching when a driver cancels.
  Future<BackupMatchingOverview> cancelRideWithBackup(
    Session session, {
    required int rideId,
    required String reason,
  }) async {
    final userId = session.authenticated!.authUserId;
    final safeReason = reason.trim().isEmpty
        ? 'Cancelled by user'
        : reason.trim();
    final now = DateTime.now().toUtc();

    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.authUserId != userId) {
      throw RideException(message: 'Ride not found.');
    }
    if (ride.status == RideStatus.cancelled ||
        ride.status == RideStatus.completed) {
      throw RideException(message: 'This ride can no longer be cancelled.');
    }

    final isDriver = ride.role == RideRole.driver;
    final hoursBefore = ride.scheduledAt.difference(now).inMinutes / 60.0;
    final cancelType = TrackShowXScoreRules.classifyCancellation(
      isDriver: isDriver,
      hoursBeforeRide: hoursBefore,
    );
    final scoreDelta = TrackShowXScoreRules.cancellationDelta(
      isDriver: isDriver,
      hoursBeforeRide: hoursBefore,
    );
    final eventType = switch (cancelType) {
      CancellationType.early => 'early_cancel',
      CancellationType.late => 'late_cancel',
      CancellationType.driverCancelled => 'driver_cancel',
      CancellationType.noShow => 'no_show',
    };

    ride.status = RideStatus.cancelled;
    ride.updatedAt = now;
    await Ride.db.updateRow(session, ride);

    await RideCancellation.db.insertRow(
      session,
      RideCancellation(
        rideId: rideId,
        cancelledByAuthUserId: userId,
        cancelledByRole: isDriver ? UserRole.driver : UserRole.passenger,
        cancellationType: cancelType,
        pickupLocation: ride.pickupLocation,
        destination: ride.destination,
        reason: safeReason,
        hoursBeforeRide: hoursBefore < 0 ? 0 : hoursBefore,
        scoreDelta: scoreDelta,
        backupTriggered: isDriver,
        isDemoData: ride.isDemoData,
        createdAt: now,
      ),
    );

    await ReliabilityEngine.applyScoreEvent(
      session,
      authUserId: userId,
      rideId: rideId,
      eventType: eventType,
      scoreDelta: scoreDelta,
      reason: cancelType == CancellationType.early
          ? 'Responsible early cancellation (${hoursBefore.toStringAsFixed(1)}h notice).'
          : isDriver
          ? 'Driver cancelled confirmed ride (${hoursBefore.clamp(0, 999).toStringAsFixed(1)}h notice).'
          : 'Late passenger cancellation (${hoursBefore.clamp(0, 999).toStringAsFixed(1)}h notice).',
      incrementCancelled: true,
      isDemoData: ride.isDemoData,
    );

    // If a passenger cancelled their copy, restore seat on the driver's ride.
    if (!isDriver && ride.sourceRideId != null) {
      final sourceRide = await Ride.db.findById(session, ride.sourceRideId!);
      if (sourceRide != null) {
        sourceRide.seatsAvailable += ride.seatsAvailable;
        sourceRide.updatedAt = now;
        await Ride.db.updateRow(session, sourceRide);

        await AppNotification.db.insertRow(
          session,
          AppNotification(
            authUserId: sourceRide.authUserId,
            title: 'Passenger cancelled',
            body:
                '${ride.partnerName} cancelled their seat on ${sourceRide.pickupLocation} → ${sourceRide.destination}. Seat restored.',
            category: 'ride',
            isRead: false,
            isDemoData: ride.isDemoData,
            createdAt: now,
          ),
        );
      }
      return getBackupMatchingOverview(session, originalRideId: rideId);
    }

    // Driver cancelled: notify all affected passengers and trigger backup matching.
    final affectedBookings = await RideBooking.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) & t.status.equals(BookingStatus.confirmed),
    );

    final affectedPassengerIds = <UuidValue>{
      for (final b in affectedBookings) b.passengerAuthUserId,
    };

    for (final booking in affectedBookings) {
      booking.status = BookingStatus.cancelled;
      booking.updatedAt = now;
      await RideBooking.db.updateRow(session, booking);
    }

    final passengerCopies = await Ride.db.find(
      session,
      where: (t) =>
          t.sourceRideId.equals(rideId) &
          t.status.notEquals(RideStatus.cancelled),
    );
    for (final copy in passengerCopies) {
      copy.status = RideStatus.cancelled;
      copy.updatedAt = now;
      await Ride.db.updateRow(session, copy);
      affectedPassengerIds.add(copy.authUserId);
    }

    for (final passengerId in affectedPassengerIds) {
      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: passengerId,
          title: 'Ride cancelled — Backup search started',
          body:
              '${ride.pickupLocation} → ${ride.destination} was cancelled by the driver. TrackShowX is finding ranked backup drivers for you.',
          category: 'safety',
          isRead: false,
          isDemoData: ride.isDemoData,
          createdAt: now,
        ),
      );
      await _generateBackupsForRide(
        session,
        originalRide: ride,
        passengerAuthUserId: passengerId,
        isDemoData: ride.isDemoData,
      );
    }

    // Also run backup matching for the cancelling user's view (useful during
    // single-account demo or driver recovery preview).
    if (!affectedPassengerIds.contains(userId)) {
      await _generateBackupsForRide(
        session,
        originalRide: ride,
        passengerAuthUserId: userId,
        isDemoData: ride.isDemoData,
      );
    }

    return getBackupMatchingOverview(session, originalRideId: rideId);
  }

  /// Marks a ride completed and optionally awards verified on-time attendance.
  Future<UserAccountProfile> completeRideWithAttendance(
    Session session, {
    required int rideId,
    bool verifiedOnTime = true,
  }) async {
    final userId = session.authenticated!.authUserId;
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.authUserId != userId) {
      throw RideException(message: 'Ride not found.');
    }
    if (ride.status == RideStatus.completed) {
      throw RideException(message: 'Ride is already completed.');
    }

    final now = DateTime.now().toUtc();
    ride.status = RideStatus.completed;
    ride.updatedAt = now;
    await Ride.db.updateRow(session, ride);

    var updatedProfile = await ReliabilityEngine.applyScoreEvent(
      session,
      authUserId: userId,
      rideId: rideId,
      eventType: 'ride_completed',
      scoreDelta: TrackShowXScoreRules.rideCompleted,
      reason: 'Completed ride: ${ride.pickupLocation} → ${ride.destination}.',
      incrementCompleted: true,
      isDemoData: ride.isDemoData,
    );

    if (verifiedOnTime) {
      updatedProfile = await ReliabilityEngine.applyScoreEvent(
        session,
        authUserId: userId,
        rideId: rideId,
        eventType: 'on_time_attendance',
        scoreDelta: TrackShowXScoreRules.onTimeAttendance,
        reason: 'Verified on-time pickup attendance.',
        isDemoData: ride.isDemoData,
      );
    }

    return updatedProfile;
  }

  /// Records a no-show incident, applying a larger penalty for repeated no-shows.
  Future<UserAccountProfile> recordNoShow(
    Session session, {
    required int rideId,
    String? notes,
  }) async {
    final userId = session.authenticated!.authUserId;
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || ride.authUserId != userId) {
      throw RideException(message: 'Ride not found.');
    }

    final profile = await ensureUserProfile(session, userId);
    final delta = TrackShowXScoreRules.noShowDelta(
      previousNoShowCount: profile.noShowCount,
    );
    final now = DateTime.now().toUtc();

    ride.status = RideStatus.cancelled;
    ride.updatedAt = now;
    await Ride.db.updateRow(session, ride);

    await RideCancellation.db.insertRow(
      session,
      RideCancellation(
        rideId: rideId,
        cancelledByAuthUserId: userId,
        cancelledByRole: ride.role == RideRole.driver
            ? UserRole.driver
            : UserRole.passenger,
        cancellationType: CancellationType.noShow,
        pickupLocation: ride.pickupLocation,
        destination: ride.destination,
        reason: (notes ?? '').trim().isEmpty
            ? 'Missed ride (no-show recorded)'
            : notes!.trim(),
        hoursBeforeRide: 0,
        scoreDelta: delta,
        backupTriggered: false,
        isDemoData: ride.isDemoData,
        createdAt: now,
      ),
    );

    return ReliabilityEngine.applyScoreEvent(
      session,
      authUserId: userId,
      rideId: rideId,
      eventType: 'no_show',
      scoreDelta: delta,
      reason: profile.noShowCount >= 1
          ? 'Repeated no-show penalty applied.'
          : 'No-show incident recorded.',
      incrementNoShow: true,
      incrementCancelled: true,
      isDemoData: ride.isDemoData,
    );
  }

  // ---------------------------------------------------------------------------
  // SMART BACKUP MATCHING & GROUP FALLBACK
  // ---------------------------------------------------------------------------

  /// Returns current Smart Backup Matching status, ranked individual driver
  /// suggestions, and Group Fallback proposals.
  Future<BackupMatchingOverview> getBackupMatchingOverview(
    Session session, {
    int? originalRideId,
  }) async {
    final userId = session.authenticated!.authUserId;

    final matches = await BackupMatch.db.find(
      session,
      where: (t) {
        var expr = t.passengerAuthUserId.equals(userId);
        if (originalRideId != null) {
          expr = expr & t.originalRideId.equals(originalRideId);
        }
        return expr;
      },
      orderBy: (t) => t.matchScore.desc(),
      limit: 30,
    );

    final fallbacks = await GroupFallbackRide.db.find(
      session,
      where: (t) {
        var expr = t.ownerAuthUserId.equals(userId);
        if (originalRideId != null) {
          expr = expr & t.originalRideId.equals(originalRideId);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );

    final latestCancellation = await RideCancellation.db.findFirstRow(
      session,
      where: (t) {
        var expr = t.cancelledByAuthUserId.equals(userId);
        if (originalRideId != null) {
          expr = expr & t.rideId.equals(originalRideId);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
    );

    final activeMatches = matches
        .where(
          (m) =>
              m.status == BackupMatchStatus.suggested ||
              m.status == BackupMatchStatus.accepted,
        )
        .toList();

    final hasAccepted =
        matches.any((m) => m.status == BackupMatchStatus.accepted) ||
        fallbacks.any((f) => f.status == BackupMatchStatus.accepted);
    final hasIndividual = activeMatches.isNotEmpty;
    final hasFallback = fallbacks.isNotEmpty;

    final overallStatus = hasAccepted
        ? BackupMatchStatus.accepted
        : hasIndividual
        ? BackupMatchStatus.suggested
        : hasFallback
        ? BackupMatchStatus.groupFallback
        : latestCancellation != null
        ? BackupMatchStatus.noMatch
        : BackupMatchStatus.searching;

    return BackupMatchingOverview(
      status: overallStatus,
      originalRideId:
          originalRideId ??
          matches.firstOrNull?.originalRideId ??
          fallbacks.firstOrNull?.originalRideId ??
          latestCancellation?.rideId,
      latestCancellation: latestCancellation,
      suggestions: matches,
      groupFallbacks: fallbacks,
      hasIndividualMatches: hasIndividual,
      hasDemoData:
          matches.any((m) => m.isDemoData) ||
          fallbacks.any((f) => f.isDemoData),
    );
  }

  /// Explicitly triggers Smart Backup Matching for a cancelled ride ID.
  Future<BackupMatchingOverview> triggerBackupMatching(
    Session session, {
    required int originalRideId,
  }) async {
    final userId = session.authenticated!.authUserId;
    final ride = await Ride.db.findById(session, originalRideId);
    if (ride == null) {
      throw RideException(message: 'Original ride not found.');
    }

    await _generateBackupsForRide(
      session,
      originalRide: ride,
      passengerAuthUserId: userId,
      isDemoData: ride.isDemoData,
    );
    return getBackupMatchingOverview(session, originalRideId: originalRideId);
  }

  /// Accepts a ranked backup driver suggestion after verifying live seat
  /// availability and creating a confirmed replacement ride.
  Future<Ride> acceptBackupMatch(
    Session session, {
    required int matchId,
  }) async {
    final userId = session.authenticated!.authUserId;
    final now = DateTime.now().toUtc();

    final match = await BackupMatch.db.findById(session, matchId);
    if (match == null || match.passengerAuthUserId != userId) {
      throw RideException(message: 'Backup suggestion not found.');
    }
    if (match.status == BackupMatchStatus.accepted) {
      throw RideException(message: 'This replacement is already confirmed.');
    }

    // Re-check seat availability on the candidate ride if it is a real DB row.
    if (match.candidateRideId != null) {
      final candidate = await Ride.db.findById(session, match.candidateRideId!);
      if (candidate != null) {
        if (candidate.status == RideStatus.cancelled ||
            candidate.seatsAvailable < 1) {
          throw RideException(
            message: 'Sorry, this backup driver no longer has available seats.',
          );
        }
        candidate.seatsAvailable -= 1;
        candidate.updatedAt = now;
        await Ride.db.updateRow(session, candidate);
      }
    }

    match.status = BackupMatchStatus.accepted;
    match.updatedAt = now;
    await BackupMatch.db.updateRow(session, match);

    // Mark competing suggestions for the same cancelled ride as resolved.
    final others = await BackupMatch.db.find(
      session,
      where: (t) =>
          t.passengerAuthUserId.equals(userId) &
          t.originalRideId.equals(match.originalRideId) &
          t.id.notEquals(matchId) &
          t.status.equals(BackupMatchStatus.suggested),
    );
    for (final other in others) {
      other.status = BackupMatchStatus.resolved;
      other.updatedAt = now;
      await BackupMatch.db.updateRow(session, other);
    }

    final replacementRide = await Ride.db.insertRow(
      session,
      Ride(
        authUserId: userId,
        vehicleType: match.vehicleType,
        role: RideRole.rider,
        status: RideStatus.confirmed,
        pickupLocation: match.pickupLocation,
        destination: match.destination,
        scheduledAt: match.scheduledAt,
        partnerName: match.candidateDriverName,
        partnerPhone: match.candidateDriverPhone,
        seatsAvailable: 1,
        totalSeats: match.availableSeats,
        vehicleDetails: match.vehicleDetails,
        driverReliabilityScore: match.candidateReliabilityScore,
        sourceRideId: match.candidateRideId,
        notes:
            'Confirmed via TrackShowX Smart Backup Matching (Match ${match.matchScore}%).',
        isDemoData: match.isDemoData,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await AppNotification.db.insertRow(
      session,
      AppNotification(
        authUserId: userId,
        title: 'Replacement confirmed!',
        body:
            '${match.candidateDriverName} (${match.candidateReliabilityScore}/100) confirmed for ${match.pickupLocation} → ${match.destination}.',
        category: 'safety',
        isRead: false,
        isDemoData: match.isDemoData,
        createdAt: now,
      ),
    );

    await ReliabilityEngine.applyScoreEvent(
      session,
      authUserId: userId,
      rideId: replacementRide.id,
      eventType: 'backup_rescue',
      scoreDelta: TrackShowXScoreRules.backupRescue,
      reason: 'Confirmed Smart Backup replacement promptly.',
      isDemoData: match.isDemoData,
      notifyUser: false,
    );

    return replacementRide;
  }

  /// Rejects a backup driver suggestion.
  Future<BackupMatch> rejectBackupMatch(
    Session session, {
    required int matchId,
  }) async {
    final userId = session.authenticated!.authUserId;
    final match = await BackupMatch.db.findById(session, matchId);
    if (match == null || match.passengerAuthUserId != userId) {
      throw RideException(message: 'Backup suggestion not found.');
    }
    match.status = BackupMatchStatus.rejected;
    match.updatedAt = DateTime.now().toUtc();
    return BackupMatch.db.updateRow(session, match);
  }

  /// Accepts a Group Fallback proposal and creates a confirmed group ride.
  Future<Ride> acceptGroupFallback(
    Session session, {
    required int fallbackId,
  }) async {
    final userId = session.authenticated!.authUserId;
    final now = DateTime.now().toUtc();

    final fallback = await GroupFallbackRide.db.findById(session, fallbackId);
    if (fallback == null || fallback.ownerAuthUserId != userId) {
      throw RideException(message: 'Group fallback option not found.');
    }
    if (fallback.status == BackupMatchStatus.accepted) {
      throw RideException(message: 'This group ride is already confirmed.');
    }

    fallback.status = BackupMatchStatus.accepted;
    fallback.updatedAt = now;
    await GroupFallbackRide.db.updateRow(session, fallback);

    final groupRide = await Ride.db.insertRow(
      session,
      Ride(
        authUserId: userId,
        vehicleType: fallback.vehicleType,
        role: RideRole.rider,
        status: RideStatus.confirmed,
        pickupLocation: fallback.pickupCorridor,
        destination: fallback.destinationCorridor,
        scheduledAt: fallback.scheduledAt,
        partnerName: fallback.suggestedDriverName,
        partnerPhone: fallback.suggestedDriverPhone,
        seatsAvailable: 1,
        totalSeats: fallback.vehicleCapacity,
        vehicleDetails: fallback.vehicleDetails,
        driverReliabilityScore: fallback.suggestedDriverReliabilityScore,
        notes:
            'Group Fallback ride (${fallback.memberCount}/${fallback.vehicleCapacity} seats): ${fallback.memberNamesCsv}.',
        isDemoData: fallback.isDemoData,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await AppNotification.db.insertRow(
      session,
      AppNotification(
        authUserId: userId,
        title: 'Group Fallback ride confirmed!',
        body:
            'Joined group ride with ${fallback.memberCount} commuters and driver ${fallback.suggestedDriverName}.',
        category: 'safety',
        isRead: false,
        isDemoData: fallback.isDemoData,
        createdAt: now,
      ),
    );

    await ReliabilityEngine.applyScoreEvent(
      session,
      authUserId: userId,
      rideId: groupRide.id,
      eventType: 'backup_rescue',
      scoreDelta: TrackShowXScoreRules.backupRescue,
      reason: 'Accepted Group Fallback shared ride.',
      isDemoData: fallback.isDemoData,
      notifyUser: false,
    );

    return groupRide;
  }

  /// Declines a Group Fallback proposal.
  Future<GroupFallbackRide> rejectGroupFallback(
    Session session, {
    required int fallbackId,
  }) async {
    final userId = session.authenticated!.authUserId;
    final fallback = await GroupFallbackRide.db.findById(session, fallbackId);
    if (fallback == null || fallback.ownerAuthUserId != userId) {
      throw RideException(message: 'Group fallback option not found.');
    }
    fallback.status = BackupMatchStatus.rejected;
    fallback.updatedAt = DateTime.now().toUtc();
    return GroupFallbackRide.db.updateRow(session, fallback);
  }

  // ---------------------------------------------------------------------------
  // REWARDS & PROFILE OVERVIEW
  // ---------------------------------------------------------------------------

  /// Returns live Rewards, Points, Milestones, and earned badges.
  Future<RewardsOverview> getRewardsOverview(Session session) async {
    final userId = session.authenticated!.authUserId;
    return ReliabilityEngine.evaluateAndAwardBadges(
      session,
      authUserId: userId,
    );
  }

  /// Returns full Profile details plus reliability history and stats.
  Future<ProfileOverview> getProfileOverview(Session session) async {
    final userId = session.authenticated!.authUserId;
    final profile = await ensureUserProfile(session, userId);

    final completed = await Ride.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) & t.status.equals(RideStatus.completed),
    );
    final upcoming = await Ride.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) &
          (t.status.equals(RideStatus.confirmed) |
              t.status.equals(RideStatus.pending)),
    );
    final cancelled = await Ride.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) & t.status.equals(RideStatus.cancelled),
    );
    final scoreHistory = await ReliabilityScoreLog.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 30,
    );

    return ProfileOverview(
      profile: profile,
      reliabilityStatus: ReliabilityCalculator.statusForScore(
        profile.reliabilityScore,
      ),
      completedRides: completed > profile.completedRidesCount
          ? completed
          : profile.completedRidesCount,
      upcomingRides: upcoming,
      cancelledRides: cancelled > profile.cancelledRidesCount
          ? cancelled
          : profile.cancelledRidesCount,
      noShowCount: profile.noShowCount,
      rewardPoints: profile.rewardPoints,
      scoreHistory: scoreHistory,
    );
  }

  // ---------------------------------------------------------------------------
  // CONTROLLED JURY DEMO MODE (Clearly flagged isDemoData = true)
  // ---------------------------------------------------------------------------

  /// Sets up the complete hackathon jury demo scenario:
  /// 1. Confirmed ride booked on a driver who cancels
  /// 2. Cancellation record + reliability score event + notifications
  /// 3. 3 ranked alternative backup drivers (by route, timing, seats, reliability)
  /// 4. Optional Group Fallback proposal if [groupFallbackOnly] is true
  Future<JuryDemoState> loadJuryDemoScenario(
    Session session, {
    bool groupFallbackOnly = false,
  }) async {
    final userId = session.authenticated!.authUserId;
    final profile = await ensureUserProfile(session, userId);
    final now = DateTime.now().toUtc();
    final departure = now.add(const Duration(hours: 2));

    // Reset previous demo backup/group entries so the jury demo is repeatable.
    await _clearDemoBackupRows(session, userId);

    final cancelledRide = await Ride.db.insertRow(
      session,
      Ride(
        authUserId: userId,
        vehicleType: RideVehicleType.car,
        role: RideRole.rider,
        status: RideStatus.cancelled,
        pickupLocation: 'Central Metro Station',
        destination: 'Tech Park Phase 2',
        scheduledAt: departure,
        partnerName: 'Rohan Verma (DEMO)',
        partnerPhone: '+91 98111 22334',
        seatsAvailable: 1,
        totalSeats: 4,
        vehicleDetails: 'Silver Swift Dzire · KA03MN4821',
        driverReliabilityScore: 68,
        estimatedFare: 90,
        notes: 'Demo ride simulating sudden driver cancellation.',
        isDemoData: true,
        createdAt: now.subtract(const Duration(hours: 3)),
        updatedAt: now,
      ),
    );

    await RideCancellation.db.insertRow(
      session,
      RideCancellation(
        rideId: cancelledRide.id!,
        cancelledByAuthUserId: userId,
        cancelledByRole: UserRole.driver,
        cancellationType: CancellationType.driverCancelled,
        pickupLocation: cancelledRide.pickupLocation,
        destination: cancelledRide.destination,
        reason: 'Driver reported vehicle breakdown (DEMO).',
        hoursBeforeRide: 2.0,
        scoreDelta: TrackShowXScoreRules.lateDriverCancel,
        backupTriggered: true,
        isDemoData: true,
        createdAt: now,
      ),
    );

    await AppNotification.db.insertRow(
      session,
      AppNotification(
        authUserId: userId,
        title: groupFallbackOnly
            ? 'DEMO: No direct driver — Group Fallback active'
            : 'DEMO: Driver cancelled — 3 backup drivers found',
        body: groupFallbackOnly
            ? 'No individual backup driver matched Central Metro → Tech Park. A 4-seat group ride has been proposed.'
            : 'Rohan Verma cancelled your confirmed ride. Review ranked replacement drivers in Smart Backup Matching.',
        category: 'safety',
        isRead: false,
        isDemoData: true,
        createdAt: now,
      ),
    );

    if (!groupFallbackOnly) {
      final demoDrivers = [
        (
          name: 'Aarav Sharma',
          phone: '+91 98765 11223',
          reliability: 96,
          pickup: 'Central Metro Station',
          dest: 'Tech Park Phase 2',
          offsetMin: 10,
          seats: 2,
          vehicle: 'White Hyundai i20 · KA01AB9012',
          type: RideVehicleType.car,
        ),
        (
          name: 'Priya Nair',
          phone: '+91 98220 44556',
          reliability: 91,
          pickup: 'Central Metro Gate 2',
          dest: 'Tech Park Main Campus',
          offsetMin: 20,
          seats: 3,
          vehicle: 'Blue Honda City · KA05CD3344',
          type: RideVehicleType.car,
        ),
        (
          name: 'Kabir Singh',
          phone: '+91 97400 77889',
          reliability: 82,
          pickup: 'Metro Circle Junction',
          dest: 'Tech Park Phase 1',
          offsetMin: 35,
          seats: 1,
          vehicle: 'Black Royal Enfield · KA02EF7711',
          type: RideVehicleType.bike,
        ),
      ];

      for (final d in demoDrivers) {
        final candTime = departure.add(Duration(minutes: d.offsetMin));
        final ranked = BackupMatchingEngine.scoreCandidate(
          targetPickup: cancelledRide.pickupLocation,
          targetDestination: cancelledRide.destination,
          targetTime: departure,
          candidatePickup: d.pickup,
          candidateDestination: d.dest,
          candidateTime: candTime,
          candidateReliabilityScore: d.reliability,
          availableSeats: d.seats,
          requiredSeats: 1,
        );
        await BackupMatch.db.insertRow(
          session,
          BackupMatch(
            originalRideId: cancelledRide.id!,
            passengerAuthUserId: userId,
            candidateDriverName: d.name,
            candidateDriverPhone: d.phone,
            candidateReliabilityScore: d.reliability,
            pickupLocation: d.pickup,
            destination: d.dest,
            scheduledAt: candTime,
            vehicleType: d.type,
            vehicleDetails: d.vehicle,
            availableSeats: d.seats,
            matchScore: ranked.matchScore,
            routeMatchScore: ranked.routeMatchScore,
            timingMatchScore: ranked.timingMatchScore,
            reliabilityWeightScore: ranked.reliabilityWeightScore,
            timeDifferenceMinutes: ranked.timeDifferenceMinutes,
            matchReason: ranked.matchReason,
            status: BackupMatchStatus.suggested,
            isDemoData: true,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
    }

    // Always build a realistic Group Fallback proposal for the corridor.
    final members = [profile.fullName, 'Ananya Iyer', 'Dev Kulkarni'];
    await GroupFallbackRide.db.insertRow(
      session,
      GroupFallbackRide(
        originalRideId: cancelledRide.id!,
        ownerAuthUserId: userId,
        pickupCorridor: 'Central Metro Corridor',
        destinationCorridor: 'Tech Park Phase 2',
        scheduledAt: departure.add(const Duration(minutes: 25)),
        suggestedDriverName: 'Meera Joshi (Verified Host)',
        suggestedDriverPhone: '+91 99001 55667',
        suggestedDriverReliabilityScore: 95,
        vehicleType: RideVehicleType.car,
        vehicleDetails: 'Toyota Innova Crysta · KA01GH5500',
        vehicleCapacity: 4,
        memberCount: members.length,
        memberNamesCsv: members.join(', '),
        status: BackupMatchStatus.groupFallback,
        isDemoData: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // Ensure at least one completed demo ride log exists for score history.
    final existingLog = await ReliabilityScoreLog.db.count(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existingLog == 0) {
      await ReliabilityEngine.applyScoreEvent(
        session,
        authUserId: userId,
        rideId: cancelledRide.id,
        eventType: 'on_time_attendance',
        scoreDelta: 0,
        reason: 'Demo baseline recorded for TrackShowX Jury Showcase.',
        isDemoData: true,
        notifyUser: false,
      );
    }

    return JuryDemoState(
      active: true,
      stepCompleted: groupFallbackOnly ? 8 : 7,
      originalRideId: cancelledRide.id,
      message: groupFallbackOnly
          ? 'Group Fallback scenario active (DEMO DATA).'
          : 'Driver cancellation & ranked backup drivers ready (DEMO DATA).',
      hasIndividualMatches: !groupFallbackOnly,
      groupFallbackCreated: true,
    );
  }

  /// Clears all TrackShowX demo rows created by Jury Demo Mode or Load Demo.
  Future<JuryDemoState> clearJuryDemo(Session session) async {
    final userId = session.authenticated!.authUserId;
    await _clearDemoBackupRows(session, userId);
    await Ride.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isDemoData.equals(true),
    );
    await AppNotification.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isDemoData.equals(true),
    );
    await ReliabilityScoreLog.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isDemoData.equals(true),
    );
    await UserReward.db.deleteWhere(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isDemoData.equals(true),
    );
    return JuryDemoState(
      active: false,
      stepCompleted: 0,
      message: 'Demo data cleared.',
      hasIndividualMatches: false,
      groupFallbackCreated: false,
    );
  }

  // ---------------------------------------------------------------------------
  // INTERNAL HELPERS
  // ---------------------------------------------------------------------------

  Future<void> _clearDemoBackupRows(
    Session session,
    UuidValue userId,
  ) async {
    await BackupMatch.db.deleteWhere(
      session,
      where: (t) =>
          t.passengerAuthUserId.equals(userId) & t.isDemoData.equals(true),
    );
    await GroupFallbackRide.db.deleteWhere(
      session,
      where: (t) =>
          t.ownerAuthUserId.equals(userId) & t.isDemoData.equals(true),
    );
    await RideCancellation.db.deleteWhere(
      session,
      where: (t) =>
          t.cancelledByAuthUserId.equals(userId) & t.isDemoData.equals(true),
    );
  }

  Future<void> _generateBackupsForRide(
    Session session, {
    required Ride originalRide,
    required UuidValue passengerAuthUserId,
    required bool isDemoData,
  }) async {
    final now = DateTime.now().toUtc();
    final windowStart = originalRide.scheduledAt.subtract(
      const Duration(hours: 3),
    );
    final windowEnd = originalRide.scheduledAt.add(const Duration(hours: 4));

    final candidateRides = await Ride.db.find(
      session,
      where: (t) =>
          t.role.equals(RideRole.driver) &
          t.status.equals(RideStatus.confirmed) &
          (t.seatsAvailable > 0) &
          t.id.notEquals(originalRide.id ?? -1) &
          t.authUserId.notEquals(originalRide.authUserId) &
          (t.scheduledAt > windowStart) &
          (t.scheduledAt < windowEnd),
      limit: 25,
    );

    final scored = <(Ride, RankedBackupCandidate)>[];
    for (final candidate in candidateRides) {
      final driverProfile = await UserAccountProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(candidate.authUserId),
      );
      final score = BackupMatchingEngine.scoreCandidate(
        targetPickup: originalRide.pickupLocation,
        targetDestination: originalRide.destination,
        targetTime: originalRide.scheduledAt,
        candidatePickup: candidate.pickupLocation,
        candidateDestination: candidate.destination,
        candidateTime: candidate.scheduledAt,
        candidateReliabilityScore:
            driverProfile?.reliabilityScore ?? candidate.driverReliabilityScore,
        availableSeats: candidate.seatsAvailable,
        requiredSeats: 1,
      );
      scored.add((candidate, score));
    }

    scored.sort((a, b) => b.$2.matchScore.compareTo(a.$2.matchScore));

    if (scored.isNotEmpty) {
      for (final (candidate, rank) in scored.take(5)) {
        await BackupMatch.db.insertRow(
          session,
          BackupMatch(
            originalRideId: originalRide.id!,
            passengerAuthUserId: passengerAuthUserId,
            candidateRideId: candidate.id,
            candidateDriverAuthUserId: candidate.authUserId,
            candidateDriverName: candidate.partnerName,
            candidateDriverPhone: candidate.partnerPhone,
            candidateReliabilityScore: rank.reliabilityWeightScore,
            pickupLocation: candidate.pickupLocation,
            destination: candidate.destination,
            scheduledAt: candidate.scheduledAt,
            vehicleType: candidate.vehicleType,
            vehicleDetails: candidate.vehicleDetails,
            availableSeats: candidate.seatsAvailable,
            matchScore: rank.matchScore,
            routeMatchScore: rank.routeMatchScore,
            timingMatchScore: rank.timingMatchScore,
            reliabilityWeightScore: rank.reliabilityWeightScore,
            timeDifferenceMinutes: rank.timeDifferenceMinutes,
            matchReason: rank.matchReason,
            status: BackupMatchStatus.suggested,
            isDemoData: isDemoData || candidate.isDemoData,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: passengerAuthUserId,
          title: '${scored.take(5).length} backup driver(s) matched!',
          body:
              'Top match: ${scored.first.$1.partnerName} (${scored.first.$2.matchScore}% match). Tap Smart Backup Matching to accept.',
          category: 'safety',
          isRead: false,
          isDemoData: isDemoData,
          createdAt: now,
        ),
      );
      return;
    }

    // No individual match found: create a Group Fallback proposal by combining
    // commuters on a similar corridor and respecting vehicle capacity.
    final similarRiders = await Ride.db.find(
      session,
      where: (t) =>
          t.role.equals(RideRole.rider) &
          t.status.notEquals(RideStatus.completed) &
          t.id.notEquals(originalRide.id ?? -1) &
          (t.scheduledAt > windowStart) &
          (t.scheduledAt < windowEnd),
      limit: 6,
    );

    final passengerProfile = await ensureUserProfile(
      session,
      passengerAuthUserId,
    );
    final memberNames = <String>{
      passengerProfile.fullName,
      for (final r in similarRiders)
        if (r.partnerName.trim().isNotEmpty) r.partnerName.trim(),
    }.toList();

    final groups = BackupMatchingEngine.partitionIntoGroups(
      commuterNames: memberNames,
      vehicleCapacity: 4,
    );
    final chosenGroup = groups.isNotEmpty
        ? groups.first
        : [passengerProfile.fullName];

    await GroupFallbackRide.db.insertRow(
      session,
      GroupFallbackRide(
        originalRideId: originalRide.id!,
        ownerAuthUserId: passengerAuthUserId,
        pickupCorridor: originalRide.pickupLocation,
        destinationCorridor: originalRide.destination,
        scheduledAt: originalRide.scheduledAt.add(const Duration(minutes: 20)),
        suggestedDriverName: 'Group Pool Coordinator',
        suggestedDriverReliabilityScore: 92,
        vehicleType: RideVehicleType.car,
        vehicleDetails: '4-Seater Assigned Fallback Sedan',
        vehicleCapacity: 4,
        memberCount: chosenGroup.length,
        memberNamesCsv: chosenGroup.join(', '),
        status: BackupMatchStatus.groupFallback,
        isDemoData: isDemoData,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await AppNotification.db.insertRow(
      session,
      AppNotification(
        authUserId: passengerAuthUserId,
        title: 'Group Fallback activated',
        body:
            'No individual driver was free. TrackShowX grouped ${chosenGroup.length} commuter(s) for ${originalRide.pickupLocation} → ${originalRide.destination}.',
        category: 'safety',
        isRead: false,
        isDemoData: isDemoData,
        createdAt: now,
      ),
    );
  }
}
