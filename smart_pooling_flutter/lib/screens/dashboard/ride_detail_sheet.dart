// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/dashboard_service.dart';
import '../../services/trackshowx_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';
import 'dashboard_widgets.dart';

/// Outcome returned when closing [showRideDetailSheet].
enum RideDetailResult {
  unchanged,
  changed,
  cancelledWithBackup,
}

/// Shows full ride details with TrackShowX actions:
/// - Complete Ride (Verified On-Time Attendance improves reliability score)
/// - Record No-Show (higher penalty for repeated no-shows)
/// - Cancel Ride (records reason, updates score, triggers Smart Backup Matching)
/// - Delete Ride Record
Future<RideDetailResult> showRideDetailSheet(
  BuildContext context,
  Ride ride,
) async {
  final result = await showModalBottomSheet<RideDetailResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      side: BorderSide(color: AppColors.border),
    ),
    builder: (_) => _RideDetailSheet(ride: ride),
  );
  return result ?? RideDetailResult.unchanged;
}

class _RideDetailSheet extends StatefulWidget {
  final Ride ride;
  const _RideDetailSheet({required this.ride});

  @override
  State<_RideDetailSheet> createState() => _RideDetailSheetState();
}

class _RideDetailSheetState extends State<_RideDetailSheet> {
  bool _busy = false;
  String? _error;

  Future<void> _confirmRide() async {
    final id = widget.ride.id;
    if (id == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await DashboardService.updateRideStatus(
        rideId: id,
        status: RideStatus.confirmed,
      );
      if (!mounted) return;
      Navigator.of(context).pop(RideDetailResult.changed);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _busy = false;
      });
    }
  }

  Future<void> _completeOnTime() async {
    final id = widget.ride.id;
    if (id == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await TrackShowXService.completeRideWithAttendance(
        rideId: id,
        verifiedOnTime: true,
      );
      if (!mounted) return;
      Navigator.of(context).pop(RideDetailResult.changed);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _busy = false;
      });
    }
  }

  Future<void> _recordNoShow() async {
    final id = widget.ride.id;
    if (id == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await TrackShowXService.recordNoShow(rideId: id);
      if (!mounted) return;
      Navigator.of(context).pop(RideDetailResult.changed);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _busy = false;
      });
    }
  }

  Future<void> _cancelWithReason() async {
    final id = widget.ride.id;
    if (id == null) return;

    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Text('Cancel Ride'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cancelling updates your reliability score based on notice time. For confirmed driver cancellations, Smart Backup Matching starts automatically.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Cancellation Reason',
                hintText: 'e.g. Schedule change, vehicle issue',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Back'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(
              controller.text.trim().isEmpty
                  ? 'Cancelled by user'
                  : controller.text.trim(),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: AppColors.error,
              foregroundColor: const Color(0xFF450A0A),
            ),
            child: const Text('Confirm Cancel'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (reason == null || !mounted) return;

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await TrackShowXService.cancelRideWithBackup(
        rideId: id,
        reason: reason,
      );
      if (!mounted) return;
      Navigator.of(context).pop(
        widget.ride.role == RideRole.driver
            ? RideDetailResult.cancelledWithBackup
            : RideDetailResult.changed,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _busy = false;
      });
    }
  }

  Future<void> _confirmDelete() async {
    final id = widget.ride.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Text('Delete ride record?'),
        content: const Text(
          'This ride record will be removed from your history.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: AppColors.error,
              foregroundColor: const Color(0xFF450A0A),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await DashboardService.deleteRide(id);
      if (!mounted) return;
      Navigator.of(context).pop(RideDetailResult.changed);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ride = widget.ride;
    final isCar = ride.vehicleType == RideVehicleType.car;
    final vehicleColor = isCar ? AppColors.accentBlue : const Color(0xFFFB923C);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: vehicleColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      vehicleTypeIcon(ride.vehicleType),
                      color: vehicleColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              vehicleTypeLabel(ride.vehicleType),
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (ride.isDemoData) const DemoDataBadge(),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          ride.role == RideRole.driver
                              ? 'Driver Offer • Reliability ${ride.driverReliabilityScore}/100'
                              : 'Passenger Booking • Driver ${ride.driverReliabilityScore}/100',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  RideStatusBadge(status: ride.status),
                ],
              ),
              const SizedBox(height: 16),
              if (_error != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.errorBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.errorBorder),
                  ),
                  child: Text(
                    _error!,
                    style: const TextStyle(
                      color: AppColors.error,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    _detailRow(
                      Icons.radio_button_checked,
                      'Pickup',
                      ride.pickupLocation,
                      iconColor: AppColors.accentBlue,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(height: 1),
                    ),
                    _detailRow(
                      Icons.location_on_rounded,
                      'Destination',
                      ride.destination,
                      iconColor: AppColors.success,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _detailTile(
                Icons.calendar_today_outlined,
                'Date & Time',
                '${formatRideDate(ride.scheduledAt)} • ${formatRideTime(ride.scheduledAt)}',
              ),
              _detailTile(
                Icons.person_outline_rounded,
                'Ride Partner',
                ride.partnerName,
              ),
              if (ride.vehicleDetails != null &&
                  ride.vehicleDetails!.isNotEmpty)
                _detailTile(
                  Icons.directions_car_outlined,
                  'Vehicle',
                  ride.vehicleDetails!,
                ),
              if (ride.partnerPhone != null && ride.partnerPhone!.isNotEmpty)
                _detailTile(
                  Icons.phone_outlined,
                  'Contact',
                  ride.partnerPhone!,
                ),
              _detailTile(
                Icons.event_seat_outlined,
                'Seats',
                '${ride.seatsAvailable}',
              ),
              if (ride.estimatedFare != null)
                _detailTile(
                  Icons.payments_outlined,
                  'Est. Fare',
                  '₹${ride.estimatedFare!.toStringAsFixed(0)}',
                ),
              if (ride.notes != null && ride.notes!.isNotEmpty)
                _detailTile(Icons.sticky_note_2_outlined, 'Notes', ride.notes!),
              const SizedBox(height: 18),
              if (_busy)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: CircularProgressIndicator(
                      color: AppColors.primaryBlue,
                    ),
                  ),
                )
              else ...[
                if (ride.status == RideStatus.pending)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FilledButton.icon(
                      onPressed: _confirmRide,
                      icon: const Icon(Icons.check_circle_outline, size: 19),
                      label: const Text('Confirm Ride'),
                    ),
                  ),
                if (ride.status == RideStatus.confirmed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FilledButton.icon(
                      onPressed: _completeOnTime,
                      icon: const Icon(Icons.verified_rounded, size: 19),
                      label: const Text('Complete (On-Time Verified +7 pts)'),
                    ),
                  ),
                if (ride.status == RideStatus.confirmed ||
                    ride.status == RideStatus.pending)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _cancelWithReason,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: const BorderSide(
                              color: AppColors.errorBorder,
                            ),
                          ),
                          icon: const Icon(Icons.cancel_outlined, size: 18),
                          label: const Text('Cancel Ride'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: _recordNoShow,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.warning,
                          side: const BorderSide(color: AppColors.border),
                        ),
                        icon: const Icon(Icons.person_off_outlined, size: 18),
                        label: const Text('No-Show'),
                      ),
                    ],
                  ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: _confirmDelete,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textMuted,
                  ),
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: const Text('Delete Ride Record'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value, {
    required Color iconColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _detailTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.accentBlue),
          const SizedBox(width: 12),
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
