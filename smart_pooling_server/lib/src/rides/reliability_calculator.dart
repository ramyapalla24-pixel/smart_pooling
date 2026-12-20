import '../generated/protocol.dart';

/// Calculated reliability score and status derived from actual ride history.
class ReliabilityResult {
  final int score;
  final ReliabilityStatus status;
  final int totalHistoryRides;

  const ReliabilityResult({
    required this.score,
    required this.status,
    required this.totalHistoryRides,
  });
}

/// Pure reliability calculator for Smart Pooling.
///
/// Uses actual historical ride outcomes ([completedRides] and [cancelledRides]):
/// - When there is no ride history yet (`total == 0`), returns `100`
///   (`excellent`) representing a clean record with zero cancellations.
/// - Otherwise computes `round((completed / (completed + cancelled)) * 100)`,
///   clamped to `0..100`.
///
/// Status bands:
/// - `90..100`: [ReliabilityStatus.excellent]
/// - `75..89`: [ReliabilityStatus.good]
/// - `55..74`: [ReliabilityStatus.average]
/// - `0..54`: [ReliabilityStatus.needsImprovement]
class ReliabilityCalculator {
  ReliabilityCalculator._();

  static ReliabilityResult calculate({
    required int completedRides,
    required int cancelledRides,
  }) {
    final safeCompleted = completedRides < 0 ? 0 : completedRides;
    final safeCancelled = cancelledRides < 0 ? 0 : cancelledRides;
    final total = safeCompleted + safeCancelled;

    final score = total == 0
        ? 100
        : ((safeCompleted / total) * 100).round().clamp(0, 100);

    return ReliabilityResult(
      score: score,
      status: statusForScore(score),
      totalHistoryRides: total,
    );
  }

  static ReliabilityStatus statusForScore(int score) {
    if (score >= 90) return ReliabilityStatus.excellent;
    if (score >= 75) return ReliabilityStatus.good;
    if (score >= 55) return ReliabilityStatus.average;
    return ReliabilityStatus.needsImprovement;
  }
}
