import 'dart:math';

import '../generated/protocol.dart';

/// Scored backup candidate produced by the deterministic TrackShowX ranking
/// algorithm (route similarity, timing proximity, available seats, reliability).
class RankedBackupCandidate {
  final int matchScore;
  final int routeMatchScore;
  final int timingMatchScore;
  final int reliabilityWeightScore;
  final int timeDifferenceMinutes;
  final String matchReason;

  const RankedBackupCandidate({
    required this.matchScore,
    required this.routeMatchScore,
    required this.timingMatchScore,
    required this.reliabilityWeightScore,
    required this.timeDifferenceMinutes,
    required this.matchReason,
  });
}

/// Pure route/timing/reliability matching engine for Smart Backup Matching
/// and Group Fallback.
class BackupMatchingEngine {
  BackupMatchingEngine._();

  /// Computes a weighted `0..100` score:
  /// - Route similarity: 40%
  /// - Timing proximity: 30%
  /// - Driver reliability score: 25%
  /// - Seat availability bonus: 5%
  static RankedBackupCandidate scoreCandidate({
    required String targetPickup,
    required String targetDestination,
    required DateTime targetTime,
    required String candidatePickup,
    required String candidateDestination,
    required DateTime candidateTime,
    required int candidateReliabilityScore,
    required int availableSeats,
    required int requiredSeats,
  }) {
    final pickupSim = textSimilarity(targetPickup, candidatePickup);
    final destSim = textSimilarity(targetDestination, candidateDestination);
    final routeScore = (((pickupSim + destSim) / 2) * 100).round().clamp(
      0,
      100,
    );

    final diffMinutes = targetTime.difference(candidateTime).inMinutes.abs();
    final timingScore = _timingScore(diffMinutes);
    final reliabilityScore = candidateReliabilityScore.clamp(0, 100);
    final seatBonus = availableSeats >= requiredSeats ? 5 : 0;

    final weighted =
        ((routeScore * 0.40) +
                (timingScore * 0.30) +
                (reliabilityScore * 0.25) +
                seatBonus)
            .round()
            .clamp(0, 100);

    final reasonParts = <String>[
      if (routeScore >= 80)
        'Strong route match ($routeScore%)'
      else if (routeScore >= 40)
        'Similar corridor ($routeScore%)'
      else
        'Nearby area',
      if (diffMinutes <= 15)
        'Departs within ${diffMinutes}m'
      else if (diffMinutes <= 60)
        '${diffMinutes}m schedule gap'
      else
        '${(diffMinutes / 60).toStringAsFixed(1)}h gap',
      'Reliability $reliabilityScore/100',
      '$availableSeats seat(s) free',
    ];

    return RankedBackupCandidate(
      matchScore: weighted,
      routeMatchScore: routeScore,
      timingMatchScore: timingScore,
      reliabilityWeightScore: reliabilityScore,
      timeDifferenceMinutes: diffMinutes,
      matchReason: reasonParts.join(' • '),
    );
  }

  /// Token-overlap + substring similarity in `0.0..1.0`.
  static double textSimilarity(String a, String b) {
    final na = a.trim().toLowerCase();
    final nb = b.trim().toLowerCase();
    if (na.isEmpty || nb.isEmpty) return 0;
    if (na == nb) return 1.0;
    if (na.contains(nb) || nb.contains(na)) return 0.85;

    final tokensA = _tokens(na);
    final tokensB = _tokens(nb);
    if (tokensA.isEmpty || tokensB.isEmpty) return 0;

    final intersection = tokensA.intersection(tokensB).length;
    final union = tokensA.union(tokensB).length;
    if (union == 0) return 0;
    return max(0.0, min(1.0, intersection / union));
  }

  static Set<String> _tokens(String value) {
    return value
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((t) => t.length >= 2)
        .toSet();
  }

  static int _timingScore(int diffMinutes) {
    if (diffMinutes <= 10) return 100;
    if (diffMinutes <= 20) return 90;
    if (diffMinutes <= 35) return 75;
    if (diffMinutes <= 60) return 60;
    if (diffMinutes <= 120) return 40;
    if (diffMinutes <= 240) return 20;
    return 5;
  }

  /// Partitions commuter names into groups respecting [vehicleCapacity].
  static List<List<String>> partitionIntoGroups({
    required List<String> commuterNames,
    required int vehicleCapacity,
  }) {
    final safeCap = vehicleCapacity < 1 ? 1 : vehicleCapacity;
    final groups = <List<String>>[];
    for (var i = 0; i < commuterNames.length; i += safeCap) {
      groups.add(
        commuterNames.sublist(i, min(i + safeCap, commuterNames.length)),
      );
    }
    return groups;
  }
}

/// Extension helpers for consistent readable enum names in notifications.
extension BackupMatchStatusLabel on BackupMatchStatus {
  String get displayLabel => switch (this) {
    BackupMatchStatus.searching => 'Searching Backups',
    BackupMatchStatus.suggested => 'Matches Ready',
    BackupMatchStatus.accepted => 'Replacement Confirmed',
    BackupMatchStatus.rejected => 'Declined',
    BackupMatchStatus.groupFallback => 'Group Fallback Active',
    BackupMatchStatus.resolved => 'Resolved',
    BackupMatchStatus.noMatch => 'No Direct Match',
  };
}
