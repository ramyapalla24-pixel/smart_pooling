// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pooling/screens/dashboard/dashboard_widgets.dart';
import 'package:smart_pooling/theme/app_theme.dart';
import 'package:smart_pooling/utils/ride_formatters.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: buildAppTheme(),
    themeMode: ThemeMode.dark,
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    ),
  );
}

void main() {
  group('ride_formatters', () {
    test('maps all ReliabilityStatus labels correctly', () {
      expect(
        reliabilityStatusLabel(ReliabilityStatus.excellent),
        'Excellent',
      );
      expect(reliabilityStatusLabel(ReliabilityStatus.good), 'Good');
      expect(reliabilityStatusLabel(ReliabilityStatus.average), 'Average');
      expect(
        reliabilityStatusLabel(ReliabilityStatus.needsImprovement),
        'Needs Improvement',
      );
    });

    test('maps all RideStatus labels correctly', () {
      expect(rideStatusLabel(RideStatus.confirmed), 'Confirmed');
      expect(rideStatusLabel(RideStatus.pending), 'Pending');
      expect(rideStatusLabel(RideStatus.cancelled), 'Cancelled');
      expect(rideStatusLabel(RideStatus.completed), 'Completed');
    });

    test('formats RideException messages directly', () {
      expect(
        formatDashboardError(RideException(message: 'No seats left.')),
        'No seats left.',
      );
    });
  });

  group('Dashboard widgets', () {
    testWidgets(
      'ReliabilityScoreCard renders score, status, and history hint',
      (
        tester,
      ) async {
        await tester.pumpWidget(
          _wrap(
            const ReliabilityScoreCard(
              score: 83,
              status: ReliabilityStatus.good,
              totalHistoryRides: 6,
            ),
          ),
        );

        expect(find.text('83'), findsOneWidget);
        expect(find.text('/ 100'), findsOneWidget);
        expect(find.text('Good'), findsOneWidget);
        expect(find.textContaining('6 past ride(s)'), findsOneWidget);
      },
    );

    testWidgets('RideCard displays route, partner, status, and DEMO badge', (
      tester,
    ) async {
      final ride = Ride(
        id: 1,
        authUserId: UuidValue.fromString(
          '00000000-0000-4000-8000-000000000001',
        ),
        vehicleType: RideVehicleType.car,
        role: RideRole.rider,
        status: RideStatus.confirmed,
        pickupLocation: 'Central Metro Station',
        destination: 'Tech Park Phase 2',
        scheduledAt: DateTime(2026, 12, 22, 9, 30),
        partnerName: 'Aarav Sharma',
        isDemoData: true,
      );

      var tapped = false;
      await tester.pumpWidget(
        _wrap(RideCard(ride: ride, onTap: () => tapped = true)),
      );

      expect(find.text('Car Pool'), findsOneWidget);
      expect(find.text('Confirmed'), findsOneWidget);
      expect(find.text('DEMO'), findsOneWidget);
      expect(find.text('Central Metro Station'), findsOneWidget);
      expect(find.text('Tech Park Phase 2'), findsOneWidget);
      expect(find.text('Aarav Sharma'), findsOneWidget);

      await tester.tap(find.text('Central Metro Station'));
      expect(tapped, isTrue);
    });

    testWidgets('QuickActionTile displays badge count and triggers onTap', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          QuickActionTile(
            label: 'Notifications',
            subtitle: '3 unread',
            icon: Icons.notifications_outlined,
            color: AppColors.warning,
            badgeCount: 3,
            onTap: () => tapped = true,
          ),
        ),
      );

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      await tester.tap(find.text('Notifications'));
      expect(tapped, isTrue);
    });

    testWidgets('DemoDataBanner triggers onClear callback', (tester) async {
      var cleared = false;
      await tester.pumpWidget(
        _wrap(DemoDataBanner(isBusy: false, onClear: () => cleared = true)),
      );

      expect(find.textContaining('DEMO'), findsOneWidget);
      await tester.tap(find.text('Clear Demo'));
      expect(cleared, isTrue);
    });
  });
}
