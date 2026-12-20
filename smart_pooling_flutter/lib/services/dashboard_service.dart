import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../client.dart';

/// Handles all Dashboard, Ride, Notification, and SOS calls against Serverpod.
class DashboardService {
  const DashboardService._();

  static Future<DashboardSummary> getSummary() {
    return client.dashboard.getSummary();
  }

  static Future<List<AppNotification>> getNotifications() {
    return client.dashboard.getNotifications();
  }

  static Future<void> markNotificationRead(int notificationId) {
    return client.dashboard.markNotificationRead(notificationId);
  }

  static Future<void> markAllNotificationsRead() {
    return client.dashboard.markAllNotificationsRead();
  }

  static Future<AppNotification> triggerEmergencyAlert({
    String? message,
    String? location,
  }) {
    return client.dashboard.triggerEmergencyAlert(
      message: message,
      location: location,
    );
  }

  static Future<DashboardSummary> loadDemoData() {
    return client.dashboard.loadDemoData();
  }

  static Future<DashboardSummary> clearDemoData() {
    return client.dashboard.clearDemoData();
  }

  static Future<List<Ride>> listMyRides() {
    return client.ride.listMyRides();
  }

  static Future<List<Ride>> findRides({
    String? query,
    RideVehicleType? vehicleType,
  }) {
    return client.ride.findRides(query: query, vehicleType: vehicleType);
  }

  static Future<Ride> offerRide({
    required RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required int seatsAvailable,
    String? vehicleDetails,
    double? estimatedFare,
    String? notes,
  }) {
    return client.ride.offerRide(
      vehicleType: vehicleType,
      pickupLocation: pickupLocation,
      destination: destination,
      scheduledAt: scheduledAt.toUtc(),
      seatsAvailable: seatsAvailable,
      vehicleDetails: vehicleDetails,
      estimatedFare: estimatedFare,
      notes: notes,
    );
  }

  static Future<Ride> requestRide({
    required RideVehicleType vehicleType,
    required String pickupLocation,
    required String destination,
    required DateTime scheduledAt,
    required String partnerName,
    String? partnerPhone,
    double? estimatedFare,
    String? notes,
  }) {
    return client.ride.requestRide(
      vehicleType: vehicleType,
      pickupLocation: pickupLocation,
      destination: destination,
      scheduledAt: scheduledAt.toUtc(),
      partnerName: partnerName,
      partnerPhone: partnerPhone,
      estimatedFare: estimatedFare,
      notes: notes,
    );
  }

  static Future<Ride> joinRide(int offeredRideId) {
    return client.ride.joinRide(offeredRideId);
  }

  static Future<Ride> updateRideStatus({
    required int rideId,
    required RideStatus status,
  }) {
    return client.ride.updateRideStatus(rideId: rideId, status: status);
  }

  static Future<void> deleteRide(int rideId) {
    return client.ride.deleteRide(rideId);
  }
}
