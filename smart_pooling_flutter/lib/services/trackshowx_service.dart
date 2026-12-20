import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../client.dart';

/// Client wrapper for all TrackShowX-specific Serverpod endpoints:
/// Join Requests, Bookings, Cancellations, Reliability Score History,
/// Smart Backup Driver Matching, Group Fallback, Rewards, and Jury Demo Mode.
class TrackShowXService {
  const TrackShowXService._();

  // Join Requests
  static Future<RideJoinRequest> sendJoinRequest({
    required int rideId,
    int seatsRequested = 1,
    String? message,
  }) {
    return client.trackshowx.sendJoinRequest(
      rideId: rideId,
      seatsRequested: seatsRequested,
      message: message,
    );
  }

  static Future<List<RideJoinRequest>> listIncomingRequests() {
    return client.trackshowx.listIncomingRequests();
  }

  static Future<List<RideJoinRequest>> listMyJoinRequests() {
    return client.trackshowx.listMyJoinRequests();
  }

  static Future<RideJoinRequest> respondToJoinRequest({
    required int requestId,
    required bool accept,
  }) {
    return client.trackshowx.respondToJoinRequest(
      requestId: requestId,
      accept: accept,
    );
  }

  // Bookings, Cancellations & Attendance
  static Future<List<RideBooking>> listMyBookings() {
    return client.trackshowx.listMyBookings();
  }

  static Future<BackupMatchingOverview> cancelRideWithBackup({
    required int rideId,
    required String reason,
  }) {
    return client.trackshowx.cancelRideWithBackup(
      rideId: rideId,
      reason: reason,
    );
  }

  static Future<UserAccountProfile> completeRideWithAttendance({
    required int rideId,
    bool verifiedOnTime = true,
  }) {
    return client.trackshowx.completeRideWithAttendance(
      rideId: rideId,
      verifiedOnTime: verifiedOnTime,
    );
  }

  static Future<UserAccountProfile> recordNoShow({
    required int rideId,
    String? notes,
  }) {
    return client.trackshowx.recordNoShow(
      rideId: rideId,
      notes: notes,
    );
  }

  // Smart Backup Matching & Group Fallback
  static Future<BackupMatchingOverview> getBackupMatchingOverview({
    int? originalRideId,
  }) {
    return client.trackshowx.getBackupMatchingOverview(
      originalRideId: originalRideId,
    );
  }

  static Future<BackupMatchingOverview> triggerBackupMatching({
    required int originalRideId,
  }) {
    return client.trackshowx.triggerBackupMatching(
      originalRideId: originalRideId,
    );
  }

  static Future<Ride> acceptBackupMatch({required int matchId}) {
    return client.trackshowx.acceptBackupMatch(matchId: matchId);
  }

  static Future<BackupMatch> rejectBackupMatch({required int matchId}) {
    return client.trackshowx.rejectBackupMatch(matchId: matchId);
  }

  static Future<Ride> acceptGroupFallback({required int fallbackId}) {
    return client.trackshowx.acceptGroupFallback(fallbackId: fallbackId);
  }

  static Future<GroupFallbackRide> rejectGroupFallback({
    required int fallbackId,
  }) {
    return client.trackshowx.rejectGroupFallback(fallbackId: fallbackId);
  }

  // Rewards & Profile
  static Future<RewardsOverview> getRewardsOverview() {
    return client.trackshowx.getRewardsOverview();
  }

  static Future<ProfileOverview> getProfileOverview() {
    return client.trackshowx.getProfileOverview();
  }

  // Controlled Hackathon Jury Demo Mode
  static Future<JuryDemoState> loadJuryDemoScenario({
    bool groupFallbackOnly = false,
  }) {
    return client.trackshowx.loadJuryDemoScenario(
      groupFallbackOnly: groupFallbackOnly,
    );
  }

  static Future<JuryDemoState> clearJuryDemo() {
    return client.trackshowx.clearJuryDemo();
  }
}
