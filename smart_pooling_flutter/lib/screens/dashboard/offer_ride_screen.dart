// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/dashboard_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';

/// Form screen to publish a Car or Bike pooling ride offer.
class OfferRideScreen extends StatefulWidget {
  final VoidCallback? onRideCreated;
  const OfferRideScreen({super.key, this.onRideCreated});

  @override
  State<OfferRideScreen> createState() => _OfferRideScreenState();
}

class _OfferRideScreenState extends State<OfferRideScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pickupController = TextEditingController();
  final _destinationController = TextEditingController();
  final _fareController = TextEditingController();
  final _notesController = TextEditingController();

  RideVehicleType _vehicleType = RideVehicleType.car;
  DateTime _selectedDate = DateTime.now().add(const Duration(hours: 2));
  TimeOfDay _selectedTime = TimeOfDay.fromDateTime(
    DateTime.now().add(const Duration(hours: 2)),
  );
  int _seats = 2;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _fareController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  DateTime get _scheduledDateTime => DateTime(
    _selectedDate.year,
    _selectedDate.month,
    _selectedDate.day,
    _selectedTime.hour,
    _selectedTime.minute,
  );

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(now) ? now : _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && mounted) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fareText = _fareController.text.trim();
    final parsedFare = fareText.isEmpty ? null : double.tryParse(fareText);

    setState(() => _submitting = true);
    try {
      await DashboardService.offerRide(
        vehicleType: _vehicleType,
        pickupLocation: _pickupController.text,
        destination: _destinationController.text,
        scheduledAt: _scheduledDateTime,
        seatsAvailable: _seats,
        estimatedFare: parsedFare,
        notes: _notesController.text,
      );
      if (!mounted) return;
      widget.onRideCreated?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your ride offer is now live!')),
      );
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxSeats = _vehicleType == RideVehicleType.bike ? 1 : 6;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Offer a Ride')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  const Text(
                    'Vehicle Type',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _vehicleOption(
                          RideVehicleType.car,
                          'Car Pooling',
                          Icons.directions_car_rounded,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _vehicleOption(
                          RideVehicleType.bike,
                          'Bike Pooling',
                          Icons.two_wheeler_rounded,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: _pickupController,
                    enabled: !_submitting,
                    validator: (v) => (v == null || v.trim().length < 3)
                        ? 'Enter a valid pickup location (min 3 characters).'
                        : null,
                    decoration: const InputDecoration(
                      labelText: 'Pickup Location',
                      hintText: 'e.g. Central Metro Station',
                      prefixIcon: Icon(Icons.radio_button_checked),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _destinationController,
                    enabled: !_submitting,
                    validator: (v) => (v == null || v.trim().length < 3)
                        ? 'Enter a valid destination (min 3 characters).'
                        : null,
                    decoration: const InputDecoration(
                      labelText: 'Destination',
                      hintText: 'e.g. Tech Park Phase 2',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _submitting ? null : _pickDate,
                          icon: const Icon(
                            Icons.calendar_today_outlined,
                            size: 18,
                          ),
                          label: Text(formatRideDate(_scheduledDateTime)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _submitting ? null : _pickTime,
                          icon: const Icon(Icons.schedule_rounded, size: 18),
                          label: Text(formatRideTime(_scheduledDateTime)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.event_seat_outlined,
                          color: AppColors.accentBlue,
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Available Seats',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: _seats > 1 && !_submitting
                              ? () => setState(() => _seats--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text(
                          '$_seats',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _seats < maxSeats && !_submitting
                              ? () => setState(() => _seats++)
                              : null,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _fareController,
                    enabled: !_submitting,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return null;
                      final parsed = double.tryParse(v.trim());
                      if (parsed == null || parsed < 0) {
                        return 'Enter a valid non-negative fare.';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Estimated Share per Seat (Optional)',
                      hintText: 'e.g. 80',
                      prefixIcon: Icon(Icons.payments_outlined),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _notesController,
                    enabled: !_submitting,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Notes (Optional)',
                      hintText: 'Vehicle color, meeting gate, helmet info...',
                      prefixIcon: Icon(Icons.sticky_note_2_outlined),
                    ),
                  ),
                  const SizedBox(height: 22),
                  FilledButton(
                    onPressed: _submitting ? null : _submit,
                    child: _submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Publish Ride Offer'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _vehicleOption(RideVehicleType type, String label, IconData icon) {
    final selected = _vehicleType == type;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: _submitting
          ? null
          : () => setState(() {
              _vehicleType = type;
              if (type == RideVehicleType.bike && _seats > 1) _seats = 1;
            }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brandNavy.withValues(alpha: 0.7)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.primaryBlue : AppColors.border,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: selected ? AppColors.accentBlue : AppColors.textSecondary,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: selected
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
