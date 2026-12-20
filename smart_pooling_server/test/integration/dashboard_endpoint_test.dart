import 'package:smart_pooling_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Dashboard and Ride endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when calling getSummary without auth then throws unauthenticated',
      () async {
        final unauthed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.dashboard.getSummary(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when offering, completing, and cancelling rides then dashboard updates reliability score dynamically',
      () async {
        final auth = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Vikram Menon',
          email: 'vikram@example.com',
          phone: '9876543210',
          password: 'RidePass@2026',
          confirmPassword: 'RidePass@2026',
        );
        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            auth.authUserId.toString(),
            {},
          ),
        );

        final initial = await endpoints.dashboard.getSummary(authed);
        expect(initial.fullName, 'Vikram Menon');
        expect(initial.reliabilityScore, 100);
        expect(initial.completedRides, 0);
        expect(initial.cancelledRides, 0);
        expect(initial.upcomingRides, isEmpty);
        expect(initial.hasDemoData, isFalse);

        final r1 = await endpoints.ride.offerRide(
          authed,
          vehicleType: RideVehicleType.car,
          pickupLocation: 'City Center',
          destination: 'Airport',
          scheduledAt: DateTime.now().toUtc().add(const Duration(hours: 3)),
          seatsAvailable: 2,
          estimatedFare: 120,
        );
        final r2 = await endpoints.ride.offerRide(
          authed,
          vehicleType: RideVehicleType.bike,
          pickupLocation: 'Metro Gate 1',
          destination: 'Tech Hub',
          scheduledAt: DateTime.now().toUtc().add(const Duration(hours: 6)),
          seatsAvailable: 1,
        );
        final r3 = await endpoints.ride.offerRide(
          authed,
          vehicleType: RideVehicleType.car,
          pickupLocation: 'South Plaza',
          destination: 'Railway Station',
          scheduledAt: DateTime.now().toUtc().add(const Duration(days: 1)),
          seatsAvailable: 3,
        );

        await endpoints.ride.updateRideStatus(
          authed,
          rideId: r1.id!,
          status: RideStatus.completed,
        );
        await endpoints.ride.updateRideStatus(
          authed,
          rideId: r2.id!,
          status: RideStatus.cancelled,
        );

        final updated = await endpoints.dashboard.getSummary(authed);
        expect(updated.completedRides, 1);
        expect(updated.cancelledRides, 1);
        expect(updated.upcomingRidesCount, 1);
        expect(updated.reliabilityScore, 50);
        expect(updated.reliabilityStatus, ReliabilityStatus.needsImprovement);
        expect(
          updated.upcomingRides.any((r) => r.id == r3.id),
          isTrue,
        );
      },
    );

    test(
      'when loading and clearing demo data then flags demo entries accurately',
      () async {
        final auth = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Meera Kapoor',
          email: 'meera@example.com',
          phone: '9876509876',
          password: 'DemoPass@2026',
          confirmPassword: 'DemoPass@2026',
        );
        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            auth.authUserId.toString(),
            {},
          ),
        );

        final demo = await endpoints.dashboard.loadDemoData(authed);
        expect(demo.hasDemoData, isTrue);
        expect(demo.completedRides, 5);
        expect(demo.cancelledRides, 1);
        expect(demo.reliabilityScore, 83);
        expect(demo.reliabilityStatus, ReliabilityStatus.good);
        expect(demo.upcomingRides.every((r) => r.isDemoData), isTrue);

        final cleared = await endpoints.dashboard.clearDemoData(authed);
        expect(cleared.hasDemoData, isFalse);
        expect(cleared.completedRides, 0);
        expect(cleared.cancelledRides, 0);
        expect(cleared.upcomingRides, isEmpty);
      },
    );

    test(
      'when triggering emergency SOS then logs a safety notification',
      () async {
        final auth = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Arjun Rao',
          email: 'arjun@example.com',
          phone: '9988776655',
          password: 'SafePass@2026',
          confirmPassword: 'SafePass@2026',
        );
        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            auth.authUserId.toString(),
            {},
          ),
        );

        final alert = await endpoints.dashboard.triggerEmergencyAlert(
          authed,
          location: 'Highway Exit 4',
          message: 'Need assistance immediately',
        );
        expect(alert.category, 'safety');
        expect(alert.body, contains('Highway Exit 4'));
        expect(alert.isRead, isFalse);

        await endpoints.dashboard.markAllNotificationsRead(authed);
        final summary = await endpoints.dashboard.getSummary(authed);
        expect(summary.unreadNotifications, 0);
      },
    );
  });
}
