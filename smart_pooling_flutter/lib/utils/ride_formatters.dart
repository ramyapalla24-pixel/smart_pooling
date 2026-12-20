// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../theme/app_theme.dart';
import 'auth_validators.dart';

/// Human-readable label for a [ReliabilityStatus].
String reliabilityStatusLabel(ReliabilityStatus status) => switch (status) {
  ReliabilityStatus.excellent => 'Excellent',
  ReliabilityStatus.good => 'Good',
  ReliabilityStatus.average => 'Average',
  ReliabilityStatus.needsImprovement => 'Needs Improvement',
};

/// Accent color matching a [ReliabilityStatus].
Color reliabilityStatusColor(ReliabilityStatus status) => switch (status) {
  ReliabilityStatus.excellent => AppColors.success,
  ReliabilityStatus.good => AppColors.accentBlue,
  ReliabilityStatus.average => AppColors.warning,
  ReliabilityStatus.needsImprovement => AppColors.error,
};

/// Short explanation matching a [ReliabilityStatus].
String reliabilityStatusHint(ReliabilityStatus status, int totalHistory) {
  if (totalHistory == 0) {
    return 'Clean slate — complete rides to build your verified score.';
  }
  return switch (status) {
    ReliabilityStatus.excellent =>
      'Top-rated commitment across $totalHistory past ride(s).',
    ReliabilityStatus.good =>
      'Consistent reliability across $totalHistory past ride(s).',
    ReliabilityStatus.average =>
      'Room to improve — avoid last-minute cancellations.',
    ReliabilityStatus.needsImprovement =>
      'Complete confirmed rides on time to rebuild trust.',
  };
}

/// Human-readable label for a [RideStatus].
String rideStatusLabel(RideStatus status) => switch (status) {
  RideStatus.confirmed => 'Confirmed',
  RideStatus.pending => 'Pending',
  RideStatus.cancelled => 'Cancelled',
  RideStatus.completed => 'Completed',
};

/// Badge foreground color for a [RideStatus].
Color rideStatusColor(RideStatus status) => switch (status) {
  RideStatus.confirmed => AppColors.success,
  RideStatus.pending => AppColors.warning,
  RideStatus.cancelled => AppColors.error,
  RideStatus.completed => AppColors.accentBlue,
};

/// Badge background color for a [RideStatus].
Color rideStatusBg(RideStatus status) => switch (status) {
  RideStatus.confirmed => AppColors.successBg,
  RideStatus.pending => const Color(0xFF33260B),
  RideStatus.cancelled => AppColors.errorBg,
  RideStatus.completed => const Color(0xFF102445),
};

/// Human-readable label for a [RideVehicleType].
String vehicleTypeLabel(RideVehicleType type) => switch (type) {
  RideVehicleType.car => 'Car Pool',
  RideVehicleType.bike => 'Bike Pool',
};

/// Icon for a [RideVehicleType].
IconData vehicleTypeIcon(RideVehicleType type) => switch (type) {
  RideVehicleType.car => Icons.directions_car_rounded,
  RideVehicleType.bike => Icons.two_wheeler_rounded,
};

/// Formats a UTC or local [DateTime] into a short date string like "Dec 20, 2026".
String formatRideDate(DateTime dateTime) {
  final local = dateTime.toLocal();
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final month = months[local.month - 1];
  return '$month ${local.day}, ${local.year}';
}

/// Formats a UTC or local [DateTime] into a short 12-hour time string like "9:30 AM".
String formatRideTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  final hour24 = local.hour;
  final period = hour24 >= 12 ? 'PM' : 'AM';
  final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  return '$hour12:$minute $period';
}

/// Formats a relative timestamp for notifications.
String formatRelativeTime(DateTime dateTime) {
  final diff = DateTime.now().difference(dateTime.toLocal());
  if (diff.inSeconds < 60) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return formatRideDate(dateTime);
}

/// Converts any ride, auth, or network exception into a friendly message.
String formatDashboardError(Object error) {
  if (error is RideException) {
    return error.message;
  }
  return formatAuthError(error);
}
