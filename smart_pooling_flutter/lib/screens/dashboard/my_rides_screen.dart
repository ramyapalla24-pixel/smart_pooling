// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/dashboard_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';
import '../trackshowx/smart_backup_screen.dart';
import 'dashboard_widgets.dart';
import 'ride_detail_sheet.dart';

/// PAGE 4: MY RIDES
///
/// Four tabs as required by TrackShowX:
/// - Upcoming Rides
/// - Completed Rides
/// - Cancelled Rides
/// - Ride History
class MyRidesScreen extends StatefulWidget {
  final VoidCallback? onRideChanged;
  final bool embedded;

  const MyRidesScreen({
    super.key,
    this.onRideChanged,
    this.embedded = false,
  });

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  List<Ride> _rides = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await DashboardService.listMyRides();
      if (!mounted) return;
      setState(() {
        _rides = list;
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

  List<Ride> _ridesForTab(int tabIndex) => switch (tabIndex) {
    0 =>
      _rides
          .where(
            (r) =>
                r.status == RideStatus.confirmed ||
                r.status == RideStatus.pending,
          )
          .toList(),
    1 => _rides.where((r) => r.status == RideStatus.completed).toList(),
    2 => _rides.where((r) => r.status == RideStatus.cancelled).toList(),
    _ => _rides,
  };

  Future<void> _openDetails(Ride ride) async {
    final result = await showRideDetailSheet(context, ride);
    if (!mounted) return;
    if (result == RideDetailResult.cancelledWithBackup) {
      widget.onRideChanged?.call();
      await _load();
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => SmartBackupScreen(
            originalRideId: ride.id,
            onChanged: () {
              widget.onRideChanged?.call();
              _load();
            },
          ),
        ),
      );
    } else if (result == RideDetailResult.changed) {
      widget.onRideChanged?.call();
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final body = Column(
      children: [
        Container(
          color: AppColors.surface,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: AppColors.primaryBlue,
            labelColor: AppColors.accentBlue,
            unselectedLabelColor: AppColors.textMuted,
            tabs: const [
              Tab(text: 'Upcoming'),
              Tab(text: 'Completed'),
              Tab(text: 'Cancelled'),
              Tab(text: 'Ride History'),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryBlue,
                  ),
                )
              : _error != null
              ? _buildError()
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildList(0),
                    _buildList(1),
                    _buildList(2),
                    _buildList(3),
                  ],
                ),
        ),
      ],
    );

    if (widget.embedded) return body;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Rides'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: body,
    );
  }

  Widget _buildError() {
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
              onPressed: _load,
              style: FilledButton.styleFrom(minimumSize: const Size(0, 42)),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(int tabIndex) {
    final items = _ridesForTab(tabIndex);
    if (items.isEmpty) {
      final label = switch (tabIndex) {
        0 => 'No upcoming rides',
        1 => 'No completed rides yet',
        2 => 'No cancelled rides',
        _ => 'No ride history yet',
      };
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.route_outlined,
                size: 48,
                color: AppColors.textMuted,
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Create or join a ride, or launch the controlled demo from Smart Backup Matching.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      color: AppColors.primaryBlue,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final ride = items[index];
          return RideCard(ride: ride, onTap: () => _openDetails(ride));
        },
      ),
    );
  }
}
