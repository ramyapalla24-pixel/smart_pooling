import 'package:smart_pooling_server/src/generated/protocol.dart';
import 'package:smart_pooling_server/src/rides/reliability_calculator.dart';
import 'package:test/test.dart';

void main() {
  group('Given ReliabilityCalculator', () {
    test('when ride history is empty then returns 100 and excellent', () {
      final result = ReliabilityCalculator.calculate(
        completedRides: 0,
        cancelledRides: 0,
      );
      expect(result.score, 100);
      expect(result.status, ReliabilityStatus.excellent);
      expect(result.totalHistoryRides, 0);
    });

    test('when 9 completed and 1 cancelled then returns 90 and excellent', () {
      final result = ReliabilityCalculator.calculate(
        completedRides: 9,
        cancelledRides: 1,
      );
      expect(result.score, 90);
      expect(result.status, ReliabilityStatus.excellent);
      expect(result.totalHistoryRides, 10);
    });

    test('when 5 completed and 1 cancelled then returns 83 and good', () {
      final result = ReliabilityCalculator.calculate(
        completedRides: 5,
        cancelledRides: 1,
      );
      expect(result.score, 83);
      expect(result.status, ReliabilityStatus.good);
    });

    test('when 2 completed and 1 cancelled then returns 67 and average', () {
      final result = ReliabilityCalculator.calculate(
        completedRides: 2,
        cancelledRides: 1,
      );
      expect(result.score, 67);
      expect(result.status, ReliabilityStatus.average);
    });

    test(
      'when 1 completed and 2 cancelled then returns 33 and needsImprovement',
      () {
        final result = ReliabilityCalculator.calculate(
          completedRides: 1,
          cancelledRides: 2,
        );
        expect(result.score, 33);
        expect(result.status, ReliabilityStatus.needsImprovement);
      },
    );

    test(
      'when only cancellations exist then returns 0 and needsImprovement',
      () {
        final result = ReliabilityCalculator.calculate(
          completedRides: 0,
          cancelledRides: 3,
        );
        expect(result.score, 0);
        expect(result.status, ReliabilityStatus.needsImprovement);
      },
    );

    test('when negative inputs are passed then clamps cleanly to 0..100', () {
      final result = ReliabilityCalculator.calculate(
        completedRides: -4,
        cancelledRides: -1,
      );
      expect(result.score, 100);
      expect(result.totalHistoryRides, 0);
    });
  });
}
