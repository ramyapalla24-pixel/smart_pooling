import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'reliability_calculator.dart';

/// Shared helper to ensure a [UserAccountProfile] exists for the authenticated
/// user (e.g., if they signed in via Email OTP).
Future<UserAccountProfile> ensureUserProfile(
  Session session,
  UuidValue authUserId,
) async {
  final existing = await UserAccountProfile.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
  if (existing != null) return existing;

  final authProfile = await session.authenticated?.userProfile(session);
  final email = (authProfile?.email ?? '').trim().toLowerCase();
  final fullName = (authProfile?.fullName ?? '').trim();
  final now = DateTime.now().toUtc();

  return UserAccountProfile.db.insertRow(
    session,
    UserAccountProfile(
      authUserId: authUserId,
      fullName: fullName.isNotEmpty
          ? fullName
          : (email.contains('@') ? email.split('@').first : 'Smart Pooler'),
      email: email,
      phone: '',
      createdAt: now,
      updatedAt: now,
    ),
  );
}

/// Authenticated dashboard, notification, emergency SOS, and optional demo
/// data endpoints for Smart Pooling.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the live dashboard summary for the signed-in user.
  Future<DashboardSummary> getSummary(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await ensureUserProfile(session, authUserId);

    final allRides = await Ride.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.scheduledAt,
    );

    final unreadNotifications = await AppNotification.db.count(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.isRead.equals(false),
    );

    final hasDemoNotification = await AppNotification.db.count(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.isDemoData.equals(true),
    );

    final now = DateTime.now().toUtc();
    final upcomingCutoff = now.subtract(const Duration(hours: 2));

    var completedRides = 0;
    var cancelledRides = 0;
    var activeUpcomingCount = 0;
    var hasDemoData = hasDemoNotification > 0;

    final upcomingRides = <Ride>[];
    final recentRides = <Ride>[];

    for (final ride in allRides) {
      if (ride.isDemoData) hasDemoData = true;

      switch (ride.status) {
        case RideStatus.completed:
          completedRides++;
          recentRides.add(ride);
        case RideStatus.cancelled:
          cancelledRides++;
          if (ride.scheduledAt.isAfter(upcomingCutoff)) {
            upcomingRides.add(ride);
          } else {
            recentRides.add(ride);
          }
        case RideStatus.confirmed:
        case RideStatus.pending:
          // Keep overdue non-completed rides visible in upcoming list so
          // the user can mark them completed or cancelled.
          activeUpcomingCount++;
          upcomingRides.add(ride);
      }
    }

    upcomingRides.sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    recentRides.sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));

    final reliability = ReliabilityCalculator.calculate(
      completedRides: completedRides,
      cancelledRides: cancelledRides,
    );

    final pendingJoinRequestsCount = await RideJoinRequest.db.count(
      session,
      where: (t) =>
          t.driverAuthUserId.equals(authUserId) &
          t.status.equals(JoinRequestStatus.pending),
    );

    final activeBackupMatchesCount = await BackupMatch.db.count(
      session,
      where: (t) =>
          t.passengerAuthUserId.equals(authUserId) &
          t.status.equals(BackupMatchStatus.suggested),
    );

    final scoreHistory = await ReliabilityScoreLog.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );

    final effectiveScore = scoreHistory.isNotEmpty
        ? profile.reliabilityScore.clamp(0, 100)
        : reliability.score;

    return DashboardSummary(
      fullName: profile.fullName,
      email: profile.email,
      phone: profile.phone,
      role: profile.role,
      reliabilityScore: effectiveScore,
      reliabilityStatus: ReliabilityCalculator.statusForScore(effectiveScore),
      rewardPoints: profile.rewardPoints,
      completedRides: completedRides,
      upcomingRidesCount: activeUpcomingCount,
      cancelledRides: cancelledRides,
      noShowCount: profile.noShowCount,
      totalHistoryRides: reliability.totalHistoryRides,
      unreadNotifications: unreadNotifications,
      pendingJoinRequestsCount: pendingJoinRequestsCount,
      activeBackupMatchesCount: activeBackupMatchesCount,
      hasDemoData: hasDemoData,
      upcomingRides: upcomingRides.take(10).toList(),
      recentRides: recentRides.take(10).toList(),
      scoreHistory: scoreHistory,
    );
  }

  /// Returns notifications for the authenticated user, newest first.
  Future<List<AppNotification>> getNotifications(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    return AppNotification.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Marks a single notification owned by the user as read.
  Future<void> markNotificationRead(
    Session session,
    int notificationId,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final row = await AppNotification.db.findById(session, notificationId);
    if (row == null || row.authUserId != authUserId) {
      throw RideException(message: 'Notification not found.');
    }
    if (!row.isRead) {
      row.isRead = true;
      await AppNotification.db.updateRow(session, row);
    }
  }

  /// Marks all unread notifications for the authenticated user as read.
  Future<void> markAllNotificationsRead(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    await AppNotification.db.updateWhere(
      session,
      columnValues: (t) => [t.isRead(true)],
      where: (t) => t.authUserId.equals(authUserId) & t.isRead.equals(false),
    );
  }

  /// Logs an Emergency / SOS safety alert notification for the user.
  Future<AppNotification> triggerEmergencyAlert(
    Session session, {
    String? message,
    String? location,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final now = DateTime.now().toUtc();
    final safeLocation = (location ?? '').trim();
    final safeMessage = (message ?? '').trim();

    final bodyParts = <String>[
      if (safeMessage.isNotEmpty)
        safeMessage
      else
        'Emergency SOS alert triggered from Smart Pooling.',
      if (safeLocation.isNotEmpty) 'Location: $safeLocation',
      'Contact local emergency services immediately if you are in danger.',
    ];

    return AppNotification.db.insertRow(
      session,
      AppNotification(
        authUserId: authUserId,
        title: 'Emergency SOS Alert Logged',
        body: bodyParts.join(' '),
        category: 'safety',
        isRead: false,
        isDemoData: false,
        createdAt: now,
      ),
    );
  }

  /// Inserts clearly labeled sample/demo rides and notifications for the
  /// authenticated user so the full dashboard can be explored right away.
  Future<DashboardSummary> loadDemoData(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final existingDemo = await Ride.db.count(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.isDemoData.equals(true),
    );
    if (existingDemo > 0) {
      return getSummary(session);
    }

    final now = DateTime.now().toUtc();

    await session.db.transaction((tx) async {
      await Ride.db.insert(
        session,
        [
          // Upcoming Confirmed Car Ride
          Ride(
            authUserId: authUserId,
            vehicleType: RideVehicleType.car,
            role: RideRole.rider,
            status: RideStatus.confirmed,
            pickupLocation: 'Central Metro Station',
            destination: 'Tech Park Phase 2',
            scheduledAt: now.add(const Duration(hours: 3)),
            partnerName: 'Aarav Sharma',
            partnerPhone: '+91 98765 11223',
            seatsAvailable: 2,
            estimatedFare: 85.0,
            notes: 'White Hyundai i20 at Gate 3.',
            isDemoData: true,
            createdAt: now,
            updatedAt: now,
          ),
          // Upcoming Pending Bike Ride
          Ride(
            authUserId: authUserId,
            vehicleType: RideVehicleType.bike,
            role: RideRole.rider,
            status: RideStatus.pending,
            pickupLocation: 'Greenwood Residency',
            destination: 'University Main Gate',
            scheduledAt: now.add(const Duration(days: 1, hours: 2)),
            partnerName: 'Priya Nair',
            partnerPhone: '+91 98220 44556',
            seatsAvailable: 1,
            estimatedFare: 40.0,
            notes: 'Spare helmet available.',
            isDemoData: true,
            createdAt: now,
            updatedAt: now,
          ),
          // Upcoming Cancelled Car Ride
          Ride(
            authUserId: authUserId,
            vehicleType: RideVehicleType.car,
            role: RideRole.rider,
            status: RideStatus.cancelled,
            pickupLocation: 'Riverside Mall',
            destination: 'Airport Terminal 1',
            scheduledAt: now.add(const Duration(days: 2, hours: 4)),
            partnerName: 'Rohan Verma',
            partnerPhone: '+91 99110 77889',
            seatsAvailable: 1,
            estimatedFare: 150.0,
            notes: 'Partner rescheduled trip.',
            isDemoData: true,
            createdAt: now,
            updatedAt: now,
          ),
          // Upcoming Offered Car Ride (as Driver)
          Ride(
            authUserId: authUserId,
            vehicleType: RideVehicleType.car,
            role: RideRole.driver,
            status: RideStatus.confirmed,
            pickupLocation: 'Lakeview Junction',
            destination: 'Downtown Business Hub',
            scheduledAt: now.add(const Duration(days: 3, hours: 1)),
            partnerName: 'Ananya Iyer',
            partnerPhone: '+91 97400 22334',
            seatsAvailable: 3,
            estimatedFare: 95.0,
            notes: 'AC sedan, punctual departure.',
            isDemoData: true,
            createdAt: now,
            updatedAt: now,
          ),
          // Completed Rides for real reliability history (5 completed, 1 cancelled = 83% Good)
          for (var i = 1; i <= 5; i++)
            Ride(
              authUserId: authUserId,
              vehicleType: i.isEven
                  ? RideVehicleType.bike
                  : RideVehicleType.car,
              role: i == 3 ? RideRole.driver : RideRole.rider,
              status: RideStatus.completed,
              pickupLocation: 'Sector ${i + 2} Stop',
              destination: i.isEven ? 'City Library' : 'IT Corridor Hub',
              scheduledAt: now.subtract(Duration(days: i * 2 + 1)),
              partnerName: const [
                'Vikram Rao',
                'Meera Joshi',
                'Kabir Singh',
                'Sneha Patel',
                'Dev Kulkarni',
              ][i - 1],
              seatsAvailable: i.isEven ? 1 : 2,
              estimatedFare: i.isEven ? 35.0 : 80.0,
              notes: 'Completed demo ride history entry.',
              isDemoData: true,
              createdAt: now.subtract(Duration(days: i * 2 + 2)),
              updatedAt: now.subtract(Duration(days: i * 2 + 1)),
            ),
        ],
        transaction: tx,
      );

      await AppNotification.db.insert(
        session,
        [
          AppNotification(
            authUserId: authUserId,
            title: 'Sample ride confirmed',
            body:
                'Your demo car pool with Aarav Sharma to Tech Park Phase 2 is confirmed.',
            category: 'ride',
            isRead: false,
            isDemoData: true,
            createdAt: now.subtract(const Duration(minutes: 25)),
          ),
          AppNotification(
            authUserId: authUserId,
            title: 'Reliability score updated',
            body:
                'Demo history loaded: 5 completed and 1 cancelled ride (83% — Good).',
            category: 'reliability',
            isRead: false,
            isDemoData: true,
            createdAt: now.subtract(const Duration(hours: 2)),
          ),
        ],
        transaction: tx,
      );
    });

    return getSummary(session);
  }

  /// Removes all sample/demo rides and notifications for the signed-in user.
  Future<DashboardSummary> clearDemoData(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    await session.db.transaction((tx) async {
      await Ride.db.deleteWhere(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) & t.isDemoData.equals(true),
        transaction: tx,
      );
      await AppNotification.db.deleteWhere(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) & t.isDemoData.equals(true),
        transaction: tx,
      );
    });
    return getSummary(session);
  }
}
