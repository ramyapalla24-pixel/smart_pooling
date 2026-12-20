import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../rides/dashboard_endpoint.dart';
import '../rides/reliability_calculator.dart';

/// Deterministic, non-random TrackShowX reliability score delta rules.
class TrackShowXScoreRules {
  TrackShowXScoreRules._();

  static const int rideCompleted = 4;
  static const int onTimeAttendance = 3;
  static const int backupRescue = 2;
  static const int earlyCancel = -2;
  static const int lateCancel = -8;
  static const int earlyDriverCancel = -4;
  static const int lateDriverCancel = -10;
  static const int firstNoShow = -15;
  static const int repeatedNoShow = -22;

  static const double responsibleNoticeHours = 6.0;

  static int cancellationDelta({
    required bool isDriver,
    required double hoursBeforeRide,
  }) {
    final isEarly = hoursBeforeRide >= responsibleNoticeHours;
    if (isDriver) {
      return isEarly ? earlyDriverCancel : lateDriverCancel;
    }
    return isEarly ? earlyCancel : lateCancel;
  }

  static CancellationType classifyCancellation({
    required bool isDriver,
    required double hoursBeforeRide,
  }) {
    if (isDriver) return CancellationType.driverCancelled;
    return hoursBeforeRide >= responsibleNoticeHours
        ? CancellationType.early
        : CancellationType.late;
  }

  static int noShowDelta({required int previousNoShowCount}) {
    return previousNoShowCount >= 1 ? repeatedNoShow : firstNoShow;
  }
}

/// Badge milestone definition evaluated deterministically from user history.
class BadgeDefinition {
  final String badgeKey;
  final String title;
  final String description;
  final String category;
  final int points;
  final int target;

  const BadgeDefinition({
    required this.badgeKey,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
    required this.target,
  });
}

const List<BadgeDefinition> trackShowXBadges = [
  BadgeDefinition(
    badgeKey: 'first_ride',
    title: 'First Mile',
    description: 'Complete your first verified TrackShowX ride.',
    category: 'rides',
    points: 50,
    target: 1,
  ),
  BadgeDefinition(
    badgeKey: 'commuter_5',
    title: 'Trusted Commuter',
    description: 'Complete 5 shared rides with zero no-shows.',
    category: 'rides',
    points: 120,
    target: 5,
  ),
  BadgeDefinition(
    badgeKey: 'punctual_pro',
    title: 'Punctual Pro',
    description: 'Verify on-time attendance on 3 rides.',
    category: 'punctuality',
    points: 100,
    target: 3,
  ),
  BadgeDefinition(
    badgeKey: 'high_reliability',
    title: 'Reliability Champion',
    description: 'Maintain a reliability score of 90 or higher.',
    category: 'reliability',
    points: 150,
    target: 90,
  ),
  BadgeDefinition(
    badgeKey: 'responsible_cancel',
    title: 'Responsible Notice',
    description: 'Cancel at least 6 hours in advance when plans change.',
    category: 'cancellation',
    points: 40,
    target: 1,
  ),
  BadgeDefinition(
    badgeKey: 'backup_hero',
    title: 'Backup Matcher',
    description: 'Successfully confirm a Smart Backup or Group Fallback ride.',
    category: 'backup',
    points: 80,
    target: 1,
  ),
];

/// Persists reliability score changes, audit logs, notifications, and
/// duplicate-safe reward badges in PostgreSQL.
class ReliabilityEngine {
  ReliabilityEngine._();

  static Future<UserAccountProfile> applyScoreEvent(
    Session session, {
    required UuidValue authUserId,
    int? rideId,
    required String eventType,
    required int scoreDelta,
    required String reason,
    bool incrementCompleted = false,
    bool incrementCancelled = false,
    bool incrementNoShow = false,
    bool isDemoData = false,
    bool notifyUser = true,
    Transaction? transaction,
  }) async {
    final profile = await ensureUserProfile(session, authUserId);
    final previousScore = profile.reliabilityScore.clamp(0, 100);
    final newScore = (previousScore + scoreDelta).clamp(0, 100);
    final now = DateTime.now().toUtc();

    profile.reliabilityScore = newScore;
    if (incrementCompleted) profile.completedRidesCount += 1;
    if (incrementCancelled) profile.cancelledRidesCount += 1;
    if (incrementNoShow) profile.noShowCount += 1;
    profile.updatedAt = now;

    final updated = await UserAccountProfile.db.updateRow(
      session,
      profile,
      transaction: transaction,
    );

    await ReliabilityScoreLog.db.insertRow(
      session,
      ReliabilityScoreLog(
        authUserId: authUserId,
        rideId: rideId,
        eventType: eventType,
        scoreDelta: scoreDelta,
        previousScore: previousScore,
        newScore: newScore,
        reason: reason,
        isDemoData: isDemoData,
        createdAt: now,
      ),
      transaction: transaction,
    );

    if (notifyUser) {
      final deltaText = scoreDelta >= 0 ? '+$scoreDelta' : '$scoreDelta';
      await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: authUserId,
          title: 'Reliability Score Updated ($deltaText)',
          body: '$reason New score: $newScore/100.',
          category: 'reliability',
          isRead: false,
          isDemoData: isDemoData,
          createdAt: now,
        ),
        transaction: transaction,
      );
    }

    await evaluateAndAwardBadges(
      session,
      authUserId: authUserId,
      isDemoData: isDemoData,
      transaction: transaction,
    );

    return updated;
  }

  /// Evaluates all TrackShowX badge milestones against real PostgreSQL history
  /// and inserts only newly unlocked badges (enforced by unique index).
  static Future<RewardsOverview> evaluateAndAwardBadges(
    Session session, {
    required UuidValue authUserId,
    bool isDemoData = false,
    Transaction? transaction,
  }) async {
    final profile = await ensureUserProfile(session, authUserId);
    final existingBadges = await UserReward.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.earnedAt.desc(),
      transaction: transaction,
    );
    final ownedKeys = existingBadges.map((b) => b.badgeKey).toSet();

    final logs = await ReliabilityScoreLog.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      transaction: transaction,
    );

    final completedRides = await Ride.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) &
          t.status.equals(RideStatus.completed),
      transaction: transaction,
    );
    final effectiveCompleted = completedRides > profile.completedRidesCount
        ? completedRides
        : profile.completedRidesCount;

    final onTimeCount = logs
        .where((l) => l.eventType == 'on_time_attendance')
        .length;
    final earlyCancelCount = logs
        .where((l) => l.eventType == 'early_cancel')
        .length;
    final backupRescueCount = logs
        .where((l) => l.eventType == 'backup_rescue')
        .length;

    final now = DateTime.now().toUtc();
    var addedPoints = 0;
    final newlyAwarded = <UserReward>[];

    for (final def in trackShowXBadges) {
      final progress = _progressFor(
        def.badgeKey,
        completedRides: effectiveCompleted,
        onTimeCount: onTimeCount,
        reliabilityScore: profile.reliabilityScore,
        earlyCancelCount: earlyCancelCount,
        backupRescueCount: backupRescueCount,
        noShowCount: profile.noShowCount,
      );

      if (progress >= def.target && !ownedKeys.contains(def.badgeKey)) {
        final reward = await UserReward.db.insertRow(
          session,
          UserReward(
            authUserId: authUserId,
            badgeKey: def.badgeKey,
            title: def.title,
            description: def.description,
            points: def.points,
            category: def.category,
            isDemoData: isDemoData,
            earnedAt: now,
          ),
          transaction: transaction,
        );
        newlyAwarded.add(reward);
        addedPoints += def.points;
        ownedKeys.add(def.badgeKey);
      }
    }

    if (addedPoints > 0) {
      profile.rewardPoints += addedPoints;
      profile.updatedAt = now;
      await UserAccountProfile.db.updateRow(
        session,
        profile,
        transaction: transaction,
      );
    }

    final allBadges = [...newlyAwarded, ...existingBadges];
    final hasDemo =
        allBadges.any((b) => b.isDemoData) || logs.any((l) => l.isDemoData);

    final milestones = trackShowXBadges.map((def) {
      final progress = _progressFor(
        def.badgeKey,
        completedRides: effectiveCompleted,
        onTimeCount: onTimeCount,
        reliabilityScore: profile.reliabilityScore,
        earlyCancelCount: earlyCancelCount,
        backupRescueCount: backupRescueCount,
        noShowCount: profile.noShowCount,
      );
      return RewardMilestone(
        badgeKey: def.badgeKey,
        title: def.title,
        description: def.description,
        category: def.category,
        points: def.points,
        currentProgress: progress.clamp(0, def.target),
        targetProgress: def.target,
        isUnlocked: ownedKeys.contains(def.badgeKey),
      );
    }).toList();

    return RewardsOverview(
      reliabilityScore: profile.reliabilityScore,
      reliabilityStatus: ReliabilityCalculator.statusForScore(
        profile.reliabilityScore,
      ),
      rewardPoints: profile.rewardPoints,
      completedRides: effectiveCompleted,
      onTimeCount: onTimeCount,
      earlyCancelCount: earlyCancelCount,
      earnedBadges: allBadges,
      milestones: milestones,
      hasDemoData: hasDemo,
    );
  }

  static int _progressFor(
    String badgeKey, {
    required int completedRides,
    required int onTimeCount,
    required int reliabilityScore,
    required int earlyCancelCount,
    required int backupRescueCount,
    required int noShowCount,
  }) => switch (badgeKey) {
    'first_ride' => completedRides,
    'commuter_5' => noShowCount == 0 ? completedRides : 0,
    'punctual_pro' => onTimeCount,
    'high_reliability' => reliabilityScore,
    'responsible_cancel' => earlyCancelCount,
    'backup_hero' => backupRescueCount,
    _ => 0,
  };
}
