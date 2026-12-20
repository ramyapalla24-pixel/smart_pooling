// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/dashboard_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';
import 'dashboard_widgets.dart';

/// Search screen for available car and bike pooling rides, plus custom ride requests.
class FindRideScreen extends StatefulWidget {
  final VoidCallback? onRideChanged;
  final bool embedded;

  const FindRideScreen({
    super.key,
    this.onRideChanged,
    this.embedded = false,
  });

  @override
  State<FindRideScreen> createState() => _FindRideScreenState();
}

class _FindRideScreenState extends State<FindRideScreen> {
  final _searchController = TextEditingController();
  RideVehicleType? _vehicleFilter;
  List<Ride> _rides = [];
  bool _loading = true;
  String? _error;
  int? _joiningId;

  @override
  void initState() {
    super.initState();
    _search();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await DashboardService.findRides(
        query: _searchController.text,
        vehicleType: _vehicleFilter,
      );
      if (!mounted) return;
      setState(() {
        _rides = results;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _loading = false;
      });
    }
  }

  Future<void> _joinRide(Ride ride) async {
    final id = ride.id;
    if (id == null || _joiningId != null) return;
    setState(() => _joiningId = id);
    try {
      await DashboardService.joinRide(id);
      if (!mounted) return;
      widget.onRideChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seat confirmed! Added to your rides.')),
      );
      await _search();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _joiningId = null);
    }
  }

  Future<void> _openRequestRideDialog() async {
    final pickupController = TextEditingController();
    final destinationController = TextEditingController();
    final partnerController = TextEditingController(text: 'Smart Pool Host');
    final formKey = GlobalKey<FormState>();
    var vehicleType = _vehicleFilter ?? RideVehicleType.car;
    var submitting = false;

    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              18,
              20,
              20 + MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Request a Custom Ride',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Creates a Pending ride request in your dashboard.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<RideVehicleType>(
                      segments: const [
                        ButtonSegment(
                          value: RideVehicleType.car,
                          label: Text('Car'),
                          icon: Icon(Icons.directions_car_rounded),
                        ),
                        ButtonSegment(
                          value: RideVehicleType.bike,
                          label: Text('Bike'),
                          icon: Icon(Icons.two_wheeler_rounded),
                        ),
                      ],
                      selected: {vehicleType},
                      onSelectionChanged: (sel) =>
                          setSheetState(() => vehicleType = sel.first),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: pickupController,
                      validator: (v) => (v == null || v.trim().length < 3)
                          ? 'Enter a valid pickup location.'
                          : null,
                      decoration: const InputDecoration(
                        labelText: 'Pickup Location',
                        prefixIcon: Icon(Icons.radio_button_checked),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: destinationController,
                      validator: (v) => (v == null || v.trim().length < 3)
                          ? 'Enter a valid destination.'
                          : null,
                      decoration: const InputDecoration(
                        labelText: 'Destination',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: partnerController,
                      validator: (v) => (v == null || v.trim().length < 2)
                          ? 'Enter a partner name.'
                          : null,
                      decoration: const InputDecoration(
                        labelText: 'Preferred Partner Name',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: submitting
                          ? null
                          : () async {
                              if (!(formKey.currentState?.validate() ??
                                  false)) {
                                return;
                              }
                              setSheetState(() => submitting = true);
                              try {
                                await DashboardService.requestRide(
                                  vehicleType: vehicleType,
                                  pickupLocation: pickupController.text,
                                  destination: destinationController.text,
                                  scheduledAt: DateTime.now().add(
                                    const Duration(hours: 4),
                                  ),
                                  partnerName: partnerController.text,
                                );
                                if (ctx.mounted) {
                                  Navigator.of(ctx).pop(true);
                                }
                              } catch (e) {
                                setSheetState(() => submitting = false);
                                if (ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(
                                      content: Text(formatDashboardError(e)),
                                    ),
                                  );
                                }
                              }
                            },
                      child: submitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Submit Ride Request'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    pickupController.dispose();
    destinationController.dispose();
    partnerController.dispose();

    if (created == true && mounted) {
      widget.onRideChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ride request added to your dashboard.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _searchController,
                onSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  hintText: 'Search pickup, destination, or partner...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    tooltip: 'Search',
                    onPressed: _search,
                    icon: const Icon(Icons.arrow_forward_rounded),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('All'),
                        selected: _vehicleFilter == null,
                        onSelected: (_) {
                          setState(() => _vehicleFilter = null);
                          _search();
                        },
                      ),
                      ChoiceChip(
                        label: const Text('Car'),
                        avatar: const Icon(
                          Icons.directions_car_rounded,
                          size: 16,
                        ),
                        selected: _vehicleFilter == RideVehicleType.car,
                        onSelected: (_) {
                          setState(() => _vehicleFilter = RideVehicleType.car);
                          _search();
                        },
                      ),
                      ChoiceChip(
                        label: const Text('Bike'),
                        avatar: const Icon(Icons.two_wheeler_rounded, size: 16),
                        selected: _vehicleFilter == RideVehicleType.bike,
                        onSelected: (_) {
                          setState(() => _vehicleFilter = RideVehicleType.bike);
                          _search();
                        },
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: _openRequestRideDialog,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Request Ride'),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(child: _buildResults()),
      ],
    );

    if (widget.embedded) return content;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Find a Ride'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _search,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: content,
    );
  }

  Widget _buildResults() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryBlue),
      );
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                color: AppColors.error,
                size: 40,
              ),
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _search,
                style: FilledButton.styleFrom(minimumSize: const Size(0, 42)),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    if (_rides.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.directions_car_outlined,
                size: 48,
                color: AppColors.textMuted,
              ),
              const SizedBox(height: 14),
              const Text(
                'No open rides found',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'No other users have published matching rides yet. Submit a custom ride request instead.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _openRequestRideDialog,
                style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                label: const Text('Request a Ride'),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _search,
      color: AppColors.primaryBlue,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 24),
        itemCount: _rides.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final ride = _rides[index];
          final busy = _joiningId == ride.id;
          return RideCard(
            ride: ride,
            onTap: () => _joinRide(ride),
            trailing: Row(
              children: [
                Text(
                  '${ride.seatsAvailable} seat(s) left',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: busy ? null : () => _joinRide(ride),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Join Ride'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
