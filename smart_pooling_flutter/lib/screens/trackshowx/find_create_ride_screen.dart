// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/dashboard_service.dart';
import '../../services/trackshowx_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';
import '../dashboard/dashboard_widgets.dart';

/// PAGE 3: FIND & CREATE RIDE
///
/// Two tabs:
/// - **Find Ride**: Search by pickup, destination, date, time, and vehicle type;
///   view driver reliability score & seats; send join requests.
/// - **Create Ride & Requests**: Drivers create rides with route, date, time,
///   seats, and vehicle details, and Accept / Reject passenger join requests.
class FindCreateRideScreen extends StatefulWidget {
  final VoidCallback? onChanged;
  final int initialTab;
  final bool embedded;

  const FindCreateRideScreen({
    super.key,
    this.onChanged,
    this.initialTab = 0,
    this.embedded = false,
  });

  @override
  State<FindCreateRideScreen> createState() => _FindCreateRideScreenState();
}

class _FindCreateRideScreenState extends State<FindCreateRideScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Find Ride state
  final _searchController = TextEditingController();
  RideVehicleType? _vehicleFilter;
  DateTime? _dateFilter;
  List<Ride> _foundRides = [];
  bool _searching = true;
  String? _searchError;
  int? _requestingRideId;

  // Create Ride state
  final _formKey = GlobalKey<FormState>();
  final _pickupController = TextEditingController();
  final _destinationController = TextEditingController();
  final _vehicleDetailsController = TextEditingController();
  final _fareController = TextEditingController();
  final _notesController = TextEditingController();
  RideVehicleType _newVehicleType = RideVehicleType.car;
  DateTime _newDate = DateTime.now().add(const Duration(hours: 2));
  TimeOfDay _newTime = TimeOfDay.fromDateTime(
    DateTime.now().add(const Duration(hours: 2)),
  );
  int _newSeats = 3;
  bool _creating = false;

  // Incoming join requests state
  List<RideJoinRequest> _incomingRequests = [];
  bool _loadingRequests = true;
  int? _respondingReqId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 1),
    );
    _search();
    _loadIncomingRequests();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _pickupController.dispose();
    _destinationController.dispose();
    _vehicleDetailsController.dispose();
    _fareController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  DateTime get _scheduledDateTime => DateTime(
    _newDate.year,
    _newDate.month,
    _newDate.day,
    _newTime.hour,
    _newTime.minute,
  );

  Future<void> _search() async {
    setState(() {
      _searching = true;
      _searchError = null;
    });
    try {
      final results = await DashboardService.findRides(
        query: _searchController.text,
        vehicleType: _vehicleFilter,
      );
      final filtered = _dateFilter == null
          ? results
          : results.where((r) {
              final d = r.scheduledAt.toLocal();
              return d.year == _dateFilter!.year &&
                  d.month == _dateFilter!.month &&
                  d.day == _dateFilter!.day;
            }).toList();
      if (!mounted) return;
      setState(() {
        _foundRides = filtered;
        _searching = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searchError = formatDashboardError(e);
        _searching = false;
      });
    }
  }

  Future<void> _loadIncomingRequests() async {
    setState(() => _loadingRequests = true);
    try {
      final reqs = await TrackShowXService.listIncomingRequests();
      if (!mounted) return;
      setState(() {
        _incomingRequests = reqs;
        _loadingRequests = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingRequests = false);
    }
  }

  Future<void> _sendJoinRequest(Ride ride) async {
    final id = ride.id;
    if (id == null || _requestingRideId != null) return;
    setState(() => _requestingRideId = id);
    try {
      await TrackShowXService.sendJoinRequest(
        rideId: id,
        seatsRequested: 1,
        message: 'Hi ${ride.partnerName}, I would like to join this ride.',
      );
      if (!mounted) return;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Join request sent! Waiting for driver approval.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _requestingRideId = null);
    }
  }

  Future<void> _respondToRequest(RideJoinRequest req, bool accept) async {
    final id = req.id;
    if (id == null || _respondingReqId != null) return;
    setState(() => _respondingReqId = id);
    try {
      await TrackShowXService.respondToJoinRequest(
        requestId: id,
        accept: accept,
      );
      if (!mounted) return;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            accept
                ? 'Request accepted! Booking confirmed.'
                : 'Request declined.',
          ),
        ),
      );
      await _loadIncomingRequests();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _respondingReqId = null);
    }
  }

  Future<void> _createRide() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fareText = _fareController.text.trim();
    final parsedFare = fareText.isEmpty ? null : double.tryParse(fareText);

    setState(() => _creating = true);
    try {
      await DashboardService.offerRide(
        vehicleType: _newVehicleType,
        pickupLocation: _pickupController.text,
        destination: _destinationController.text,
        scheduledAt: _scheduledDateTime,
        seatsAvailable: _newSeats,
        vehicleDetails: _vehicleDetailsController.text,
        estimatedFare: parsedFare,
        notes: _notesController.text,
      );
      if (!mounted) return;
      _pickupController.clear();
      _destinationController.clear();
      _vehicleDetailsController.clear();
      _fareController.clear();
      _notesController.clear();
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ride created and published for passengers!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  Future<void> _pickFilterDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateFilter ?? now,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null && mounted) {
      setState(() => _dateFilter = picked);
      _search();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = TabBar(
      controller: _tabController,
      indicatorColor: AppColors.primaryBlue,
      labelColor: AppColors.accentBlue,
      unselectedLabelColor: AppColors.textMuted,
      tabs: [
        const Tab(
          icon: Icon(Icons.search_rounded, size: 19),
          text: 'Find Ride',
        ),
        Tab(
          icon: Badge.count(
            count: _incomingRequests
                .where((r) => r.status == JoinRequestStatus.pending)
                .length,
            isLabelVisible: _incomingRequests.any(
              (r) => r.status == JoinRequestStatus.pending,
            ),
            backgroundColor: AppColors.error,
            child: const Icon(Icons.add_road_rounded, size: 19),
          ),
          text: 'Create & Requests',
        ),
      ],
    );

    final body = Column(
      children: [
        Container(
          color: AppColors.surface,
          child: tabs,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildFindRideTab(),
              _buildCreateRideTab(),
            ],
          ),
        ),
      ],
    );

    if (widget.embedded) return body;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Find & Create Ride')),
      body: body,
    );
  }

  Widget _buildFindRideTab() {
    return Column(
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
                  hintText: 'Pickup, destination, or driver name...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    tooltip: 'Search',
                    onPressed: _search,
                    icon: const Icon(Icons.arrow_forward_rounded),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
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
                    selected: _vehicleFilter == RideVehicleType.car,
                    onSelected: (_) {
                      setState(() => _vehicleFilter = RideVehicleType.car);
                      _search();
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Bike'),
                    selected: _vehicleFilter == RideVehicleType.bike,
                    onSelected: (_) {
                      setState(() => _vehicleFilter = RideVehicleType.bike);
                      _search();
                    },
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.calendar_today_outlined, size: 15),
                    label: Text(
                      _dateFilter == null
                          ? 'Any Date'
                          : formatRideDate(_dateFilter!),
                    ),
                    onPressed: _pickFilterDate,
                  ),
                  if (_dateFilter != null)
                    TextButton(
                      onPressed: () {
                        setState(() => _dateFilter = null);
                        _search();
                      },
                      child: const Text('Clear date'),
                    ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _searching
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryBlue,
                  ),
                )
              : _searchError != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _searchError!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _search,
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(0, 40),
                          ),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : _foundRides.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(28),
                    child: Text(
                      'No matching offered rides yet. Create a ride on the next tab or try the Jury Demo in Smart Backup Matching.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _search,
                  color: AppColors.primaryBlue,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                    itemCount: _foundRides.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, index) {
                      final ride = _foundRides[index];
                      final busy = _requestingRideId == ride.id;
                      return RideCard(
                        ride: ride,
                        onTap: () => _sendJoinRequest(ride),
                        trailing: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.successBorder,
                                ),
                              ),
                              child: Text(
                                'Driver ${ride.driverReliabilityScore}/100',
                                style: const TextStyle(
                                  color: AppColors.success,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${ride.seatsAvailable} seat(s)',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                            const Spacer(),
                            FilledButton(
                              onPressed: busy
                                  ? null
                                  : () => _sendJoinRequest(ride),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 38),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                              ),
                              child: busy
                                  ? const SizedBox(
                                      width: 15,
                                      height: 15,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text('Send Request'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildCreateRideTab() {
    final maxSeats = _newVehicleType == RideVehicleType.bike ? 1 : 6;
    return RefreshIndicator(
      onRefresh: _loadIncomingRequests,
      color: AppColors.primaryBlue,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Form(
                  key: _formKey,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Publish a Ride (Driver)',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SegmentedButton<RideVehicleType>(
                          segments: const [
                            ButtonSegment(
                              value: RideVehicleType.car,
                              label: Text('Car Pool'),
                              icon: Icon(Icons.directions_car_rounded),
                            ),
                            ButtonSegment(
                              value: RideVehicleType.bike,
                              label: Text('Bike Pool'),
                              icon: Icon(Icons.two_wheeler_rounded),
                            ),
                          ],
                          selected: {_newVehicleType},
                          onSelectionChanged: (s) => setState(() {
                            _newVehicleType = s.first;
                            if (_newVehicleType == RideVehicleType.bike &&
                                _newSeats > 1) {
                              _newSeats = 1;
                            }
                          }),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _pickupController,
                          validator: (v) => (v == null || v.trim().length < 3)
                              ? 'Enter pickup location.'
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Pickup Location',
                            prefixIcon: Icon(Icons.radio_button_checked),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _destinationController,
                          validator: (v) => (v == null || v.trim().length < 3)
                              ? 'Enter destination.'
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Destination',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _vehicleDetailsController,
                          decoration: const InputDecoration(
                            labelText: 'Vehicle Details (Model / Plate)',
                            hintText: 'e.g. White Hyundai i20 · KA01AB1234',
                            prefixIcon: Icon(Icons.directions_car_outlined),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () async {
                                  final now = DateTime.now();
                                  final d = await showDatePicker(
                                    context: context,
                                    initialDate: _newDate.isBefore(now)
                                        ? now
                                        : _newDate,
                                    firstDate: now,
                                    lastDate: now.add(const Duration(days: 90)),
                                  );
                                  if (d != null && mounted) {
                                    setState(() => _newDate = d);
                                  }
                                },
                                icon: const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 16,
                                ),
                                label: Text(formatRideDate(_scheduledDateTime)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () async {
                                  final t = await showTimePicker(
                                    context: context,
                                    initialTime: _newTime,
                                  );
                                  if (t != null && mounted) {
                                    setState(() => _newTime = t);
                                  }
                                },
                                icon: const Icon(
                                  Icons.schedule_rounded,
                                  size: 16,
                                ),
                                label: Text(formatRideTime(_scheduledDateTime)),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.event_seat_outlined,
                              color: AppColors.accentBlue,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Available Seats',
                              style: TextStyle(color: AppColors.textPrimary),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: _newSeats > 1
                                  ? () => setState(() => _newSeats--)
                                  : null,
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '$_newSeats',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            IconButton(
                              onPressed: _newSeats < maxSeats
                                  ? () => setState(() => _newSeats++)
                                  : null,
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _fareController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Fare Share per Seat (Optional)',
                            prefixIcon: Icon(Icons.payments_outlined),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          decoration: const InputDecoration(
                            labelText: 'Notes (Optional)',
                            prefixIcon: Icon(Icons.sticky_note_2_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _creating ? null : _createRide,
                          icon: _creating
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.publish_rounded),
                          label: const Text('Create Ride'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Incoming Passenger Join Requests',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                if (_loadingRequests)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  )
                else if (_incomingRequests.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Text(
                      'No join requests yet. When passengers request your rides, accept or reject them here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                else
                  for (final req in _incomingRequests) ...[
                    _buildRequestCard(req),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequestCard(RideJoinRequest req) {
    final busy = _respondingReqId == req.id;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person_rounded, color: AppColors.accentBlue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${req.passengerName} • Reliability ${req.passengerReliabilityScore}/100',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                req.status.name.toUpperCase(),
                style: TextStyle(
                  color: req.status == JoinRequestStatus.accepted
                      ? AppColors.success
                      : req.status == JoinRequestStatus.rejected
                      ? AppColors.error
                      : AppColors.warning,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Ride #${req.rideId} • ${req.seatsRequested} seat(s)',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
            ),
          ),
          if (req.message != null && req.message!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '"${req.message!}"',
              style: const TextStyle(
                color: AppColors.textMuted,
                fontStyle: FontStyle.italic,
                fontSize: 12,
              ),
            ),
          ],
          if (req.status == JoinRequestStatus.pending) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: busy ? null : () => _respondToRequest(req, true),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 38),
                    ),
                    child: const Text('Accept'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: busy
                        ? null
                        : () => _respondToRequest(req, false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 38),
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.errorBorder),
                    ),
                    child: const Text('Reject'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
