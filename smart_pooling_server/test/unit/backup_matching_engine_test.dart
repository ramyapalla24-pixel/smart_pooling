import 'package:smart_pooling_server/src/generated/protocol.dart';
import 'package:smart_pooling_server/src/trackshowx/backup_matching_engine.dart';
import 'package:smart_pooling_server/src/trackshowx/reliability_engine.dart';
import 'package:test/test.dart';

void main() {
  group('Given BackupMatchingEngine', () {
    test(
      'when ranking candidates then prefers exact route, close timing, and high reliability',
      () {
        final targetTime = DateTime.utc(2026, 12, 22, 9, 0);

        final strong = BackupMatchingEngine.scoreCandidate(
          targetPickup: 'Central Metro Station',
          targetDestination: 'Tech Park Phase 2',
          targetTime: targetTime,
          candidatePickup: 'Central Metro Station',
          candidateDestination: 'Tech Park Phase 2',
          candidateTime: targetTime.add(const Duration(minutes: 10)),
          candidateReliabilityScore: 96,
          availableSeats: 2,
          requiredSeats: 1,
        );

        final weak = BackupMatchingEngine.scoreCandidate(
          targetPickup: 'Central Metro Station',
          targetDestination: 'Tech Park Phase 2',
          targetTime: targetTime,
          candidatePickup: 'South Airport Road',
          candidateDestination: 'Old Harbor',
          candidateTime: targetTime.add(const Duration(hours: 3)),
          candidateReliabilityScore: 52,
          availableSeats: 1,
          requiredSeats: 1,
        );

        expect(strong.matchScore, greaterThan(weak.matchScore));
        expect(strong.routeMatchScore, 100);
        expect(strong.timingMatchScore, 100);
        expect(strong.matchReason, contains('Strong route match'));
      },
    );

    test(
      'when partitioning commuters into group fallback then respects vehicle capacity',
      () {
        final groups = BackupMatchingEngine.partitionIntoGroups(
          commuterNames: ['A', 'B', 'C', 'D', 'E'],
          vehicleCapacity: 4,
        );
        expect(groups.length, 2);
        expect(groups[0], ['A', 'B', 'C', 'D']);
        expect(groups[1], ['E']);
      },
    );
  });

  group('Given TrackShowXScoreRules', () {
    test(
      'when passenger cancels early vs late then early penalty is smaller',
      () {
        final early = TrackShowXScoreRules.cancellationDelta(
          isDriver: false,
          hoursBeforeRide: 10,
        );
        final late = TrackShowXScoreRules.cancellationDelta(
          isDriver: false,
          hoursBeforeRide: 1,
        );
        expect(early.abs(), lessThan(late.abs()));
        expect(
          TrackShowXScoreRules.classifyCancellation(
            isDriver: false,
            hoursBeforeRide: 10,
          ),
          CancellationType.early,
        );
        expect(
          TrackShowXScoreRules.classifyCancellation(
            isDriver: false,
            hoursBeforeRide: 1,
          ),
          CancellationType.late,
        );
      },
    );

    test(
      'when repeated no-shows occur then penalty increases significantly',
      () {
        final first = TrackShowXScoreRules.noShowDelta(previousNoShowCount: 0);
        final repeat = TrackShowXScoreRules.noShowDelta(previousNoShowCount: 1);
        expect(repeat, lessThan(first));
      },
    );
  });
}
