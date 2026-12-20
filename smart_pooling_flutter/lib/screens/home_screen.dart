// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../services/auth_service.dart';
import '../services/dashboard_service.dart';
import '../services/trackshowx_service.dart';
import '../theme/app_theme.dart';
import '../utils/auth_validators.dart';
import '../utils/ride_formatters.dart';
import 'dashboard/dashboard_widgets.dart';
import 'dashboard/emergency_sos_screen.dart';
import 'dashboard/my_rides_screen.dart';
import 'dashboard/notifications_screen.dart';
import 'dashboard/ride_detail_sheet.dart';
import 'trackshowx/find_create_ride_screen.dart';
import 'trackshowx/rewards_screen.dart';
import 'trackshowx/smart_backup_screen.dart';

/// Main TrackShowX authenticated shell connecting all 7 core pages:
/// Login/Register -> Dashboard -> Find & Create Ride -> My Rides ->
/// Smart Backup Matching -> Rewards & Achievements -> Profile.
class HomeScreen extends StatefulWidget {
  final Future<void> Function()? onSignOut;
  const HomeScreen({super.key, this.onSignOut});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  DashboardSummary? _summary;
  bool _loading = true;
  bool _busyDemo = false;
  String? _error;
  bool _signingOut = false;

  int _refreshToken = 0;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final summary = await DashboardService.getSummary();
      if (!mounted) return;
      setState(() {
        _summary = summary;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _loading = false;
      });
    }
  }

  void _notifyDataChanged() {
    _refreshToken++;
    _loadDashboard(silent: true);
  }

  Future<void> _runJuryDemo({bool groupFallbackOnly = false}) async {
    if (_busyDemo) return;
    setState(() => _busyDemo = true);
    try {
      await TrackShowXService.loadJuryDemoScenario(
        groupFallbackOnly: groupFallbackOnly,
      );
      if (!mounted) return;
      _refreshToken++;
      await _loadDashboard(silent: true);
      setState(() {
        _busyDemo = false;
        _selectedIndex = 3; // Jump straight to Smart Backup Matching!
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              groupFallbackOnly
                  ? 'DEMO: Group Fallback activated. Review details below.'
                  : 'DEMO: Driver cancelled! Ranked backup drivers ready.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _busyDemo = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    }
  }

  Future<void> _clearDemoData() async {
    if (_busyDemo) return;
    setState(() => _busyDemo = true);
    try {
      await TrackShowXService.clearJuryDemo();
      if (!mounted) return;
      _refreshToken++;
      await _loadDashboard(silent: true);
      setState(() => _busyDemo = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Demo records cleared.')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _busyDemo = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    }
  }

  Future<void> _openCreateRideTab() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FindCreateRideScreen(
          initialTab: 1,
          onChanged: _notifyDataChanged,
        ),
      ),
    );
    if (mounted) _notifyDataChanged();
  }

  Future<void> _openRewards() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const RewardsScreen()),
    );
    if (mounted) await _loadDashboard(silent: true);
  }

  Future<void> _openNotifications() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotificationsScreen(onChanged: _notifyDataChanged),
      ),
    );
    if (mounted) await _loadDashboard(silent: true);
  }

  Future<void> _openEmergencySos() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EmergencySosScreen(onAlertLogged: _notifyDataChanged),
      ),
    );
    if (mounted) await _loadDashboard(silent: true);
  }

  Future<void> _openRideDetails(Ride ride) async {
    final result = await showRideDetailSheet(context, ride);
    if (!mounted) return;
    if (result == RideDetailResult.cancelledWithBackup) {
      _notifyDataChanged();
      setState(() => _selectedIndex = 3);
    } else if (result == RideDetailResult.changed) {
      _notifyDataChanged();
    }
  }

  Future<void> _openEditProfile() async {
    final summary = _summary;
    if (summary == null) return;

    final nameController = TextEditingController(text: summary.fullName);
    final phoneController = TextEditingController(text: summary.phone);
    final photoController = TextEditingController();
    var selectedRole = summary.role;
    final formKey = GlobalKey<FormState>();
    var saving = false;

    final saved = await showModalBottomSheet<bool>(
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
                      'Edit Profile',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<UserRole>(
                      segments: const [
                        ButtonSegment(
                          value: UserRole.passenger,
                          label: Text('Passenger'),
                          icon: Icon(Icons.person_outline_rounded, size: 17),
                        ),
                        ButtonSegment(
                          value: UserRole.driver,
                          label: Text('Driver'),
                          icon: Icon(Icons.directions_car_rounded, size: 17),
                        ),
                      ],
                      selected: {selectedRole},
                      onSelectionChanged: (sel) =>
                          setSheetState(() => selectedRole = sel.first),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: nameController,
                      validator: AuthValidators.validateFullName,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: AuthValidators.validatePhone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: photoController,
                      keyboardType: TextInputType.url,
                      decoration: const InputDecoration(
                        labelText: 'Profile Photo URL (Optional)',
                        hintText: 'https://...',
                        prefixIcon: Icon(Icons.image_outlined),
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: saving
                          ? null
                          : () async {
                              if (!(formKey.currentState?.validate() ??
                                  false)) {
                                return;
                              }
                              setSheetState(() => saving = true);
                              try {
                                await AuthService.updateProfile(
                                  fullName: nameController.text,
                                  phone: phoneController.text,
                                  role: selectedRole,
                                  photoUrl: photoController.text.trim().isEmpty
                                      ? null
                                      : photoController.text.trim(),
                                );
                                if (ctx.mounted) Navigator.of(ctx).pop(true);
                              } catch (e) {
                                setSheetState(() => saving = false);
                                if (ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(
                                      content: Text(formatDashboardError(e)),
                                    ),
                                  );
                                }
                              }
                            },
                      child: saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Save Changes'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    nameController.dispose();
    phoneController.dispose();
    photoController.dispose();

    if (saved == true && mounted) {
      await _loadDashboard(silent: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated.')),
        );
      }
    }
  }

  Future<void> _confirmSignOut() async {
    if (widget.onSignOut == null || _signingOut) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Text(
          'Sign out?',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const Text(
          'You will need to sign in again to access TrackShowX.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: AppColors.error,
              foregroundColor: const Color(0xFF450A0A),
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _signingOut = true);
    try {
      await widget.onSignOut!();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
      setState(() => _signingOut = false);
    }
  }

  String _appBarTitle() => switch (_selectedIndex) {
    1 => 'Find & Create Ride',
    2 => 'My Rides',
    3 => 'Smart Backup',
    4 => 'Profile',
    _ => 'TrackShowX',
  };

  @override
  Widget build(BuildContext context) {
    final unread = _summary?.unreadNotifications ?? 0;
    final backupCount = _summary?.activeBackupMatchesCount ?? 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Row(
          children: [
            const Icon(
              Icons.commute_rounded,
              color: AppColors.accentBlue,
              size: 24,
            ),
            const SizedBox(width: 10),
            Text(
              _appBarTitle(),
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('appbar_sos_button'),
            tooltip: 'Emergency / SOS',
            onPressed: _openEmergencySos,
            icon: const Icon(Icons.sos_rounded, color: AppColors.error),
          ),
          IconButton(
            key: const Key('appbar_notifications_button'),
            tooltip: 'Notifications',
            onPressed: _openNotifications,
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
              backgroundColor: AppColors.error,
              child: const Icon(
                Icons.notifications_outlined,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          if (widget.onSignOut != null)
            IconButton(
              key: const Key('sign_out_button'),
              tooltip: 'Sign out',
              onPressed: _signingOut ? null : _confirmSignOut,
              icon: _signingOut
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.accentBlue,
                      ),
                    )
                  : const Icon(
                      Icons.logout_rounded,
                      color: AppColors.accentBlue,
                    ),
            ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildDashboardTab(),
          FindCreateRideScreen(
            key: ValueKey('findcreate_$_refreshToken'),
            embedded: true,
            onChanged: _notifyDataChanged,
          ),
          MyRidesScreen(
            key: ValueKey('myrides_$_refreshToken'),
            embedded: true,
            onRideChanged: _notifyDataChanged,
          ),
          SmartBackupScreen(
            key: ValueKey('backup_$_refreshToken'),
            embedded: true,
            onChanged: _notifyDataChanged,
          ),
          _buildProfileTab(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() => _selectedIndex = index);
            if (index == 0 || index == 4) _loadDashboard(silent: true);
          },
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.search_rounded),
              label: 'Rides',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.directions_car_rounded),
              label: 'My Rides',
            ),
            BottomNavigationBarItem(
              icon: Badge.count(
                count: backupCount,
                isLabelVisible: backupCount > 0,
                backgroundColor: AppColors.accentBlue,
                child: const Icon(Icons.swap_calls_rounded),
              ),
              label: 'Backup',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardTab() {
    if (_loading && _summary == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryBlue),
      );
    }

    if (_error != null && _summary == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  color: AppColors.error,
                  size: 46,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Unable to load dashboard',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _loadDashboard,
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final summary = _summary!;

    return RefreshIndicator(
      onRefresh: () => _loadDashboard(silent: true),
      color: AppColors.primaryBlue,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final horizontalPadding = isWide ? 28.0 : 18.0;

          final overviewSection = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (summary.hasDemoData) ...[
                DemoDataBanner(isBusy: _busyDemo, onClear: _clearDemoData),
                const SizedBox(height: 14),
              ],
              _buildWelcomeBanner(summary),
              const SizedBox(height: 16),
              ReliabilityScoreCard(
                score: summary.reliabilityScore,
                status: summary.reliabilityStatus,
                totalHistoryRides: summary.totalHistoryRides,
              ),
              const SizedBox(height: 14),
              _buildStatsRow(summary),
              const SizedBox(height: 16),
              _buildJuryDemoStrip(),
              const SizedBox(height: 22),
              _buildSectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              _buildQuickActionsGrid(summary, constraints.maxWidth, isWide),
            ],
          );

          final ridesSection = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionTitle('Upcoming Rides'),
                  TextButton(
                    onPressed: () => setState(() => _selectedIndex = 2),
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _buildUpcomingRides(summary),
              if (summary.scoreHistory.isNotEmpty) ...[
                const SizedBox(height: 22),
                _buildSectionTitle('Recent Reliability History'),
                const SizedBox(height: 10),
                _buildScoreHistoryList(summary.scoreHistory.take(4).toList()),
              ],
            ],
          );

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              18,
              horizontalPadding,
              28,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1240),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 5, child: overviewSection),
                          const SizedBox(width: 24),
                          Expanded(flex: 5, child: ridesSection),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          overviewSection,
                          const SizedBox(height: 24),
                          ridesSection,
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeBanner(DashboardSummary summary) {
    final trimmed = summary.fullName.trim();
    final firstName = trimmed.isNotEmpty
        ? trimmed.split(RegExp(r'\s+')).first
        : 'Commuter';
    final roleLabel = summary.role == UserRole.driver ? 'DRIVER' : 'PASSENGER';

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryBlue.withValues(alpha: 0.4),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.14),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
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
                      'Hi, $firstName!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        roleLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'TrackShowX protects your commute with Reliability Scores & Smart Backup Matching.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.verified_user_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(DashboardSummary summary) {
    return Row(
      children: [
        Expanded(
          child: StatMetricCard(
            label: 'Completed',
            value: summary.completedRides,
            icon: Icons.task_alt_rounded,
            accentColor: AppColors.success,
            onTap: () => setState(() => _selectedIndex = 2),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: StatMetricCard(
            label: 'Upcoming',
            value: summary.upcomingRidesCount,
            icon: Icons.schedule_rounded,
            accentColor: AppColors.accentBlue,
            onTap: () => setState(() => _selectedIndex = 2),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: StatMetricCard(
            label: 'Cancelled',
            value: summary.cancelledRides,
            icon: Icons.cancel_outlined,
            accentColor: AppColors.error,
            onTap: () => setState(() => _selectedIndex = 2),
          ),
        ),
      ],
    );
  }

  Widget _buildJuryDemoStrip() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryBlue.withValues(alpha: 0.45),
        ),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt_rounded, color: AppColors.accentBlue, size: 20),
              SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Jury Demo: Simulate driver cancellation & backup match',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          FilledButton(
            onPressed: _busyDemo
                ? null
                : () => _runJuryDemo(groupFallbackOnly: false),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 36),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            child: _busyDemo
                ? const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Run Demo'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid(
    DashboardSummary summary,
    double maxWidth,
    bool isWide,
  ) {
    final crossAxisCount = isWide ? 2 : (maxWidth >= 560 ? 3 : 2);
    final actions = [
      QuickActionTile(
        key: const Key('qa_find_ride'),
        label: 'Find Ride',
        subtitle: 'Search drivers',
        icon: Icons.search_rounded,
        color: AppColors.accentBlue,
        onTap: () => setState(() => _selectedIndex = 1),
      ),
      QuickActionTile(
        key: const Key('qa_create_ride'),
        label: 'Create Ride',
        subtitle: summary.pendingJoinRequestsCount > 0
            ? '${summary.pendingJoinRequestsCount} request(s)'
            : 'Publish & seats',
        icon: Icons.add_circle_outline_rounded,
        color: AppColors.success,
        badgeCount: summary.pendingJoinRequestsCount,
        onTap: _openCreateRideTab,
      ),
      QuickActionTile(
        key: const Key('qa_my_rides'),
        label: 'My Rides',
        subtitle: '4-tab history',
        icon: Icons.directions_car_rounded,
        color: const Color(0xFF818CF8),
        onTap: () => setState(() => _selectedIndex = 2),
      ),
      QuickActionTile(
        key: const Key('qa_backup'),
        label: 'Smart Backup',
        subtitle: summary.activeBackupMatchesCount > 0
            ? '${summary.activeBackupMatchesCount} match(es)'
            : 'Auto-rescue',
        icon: Icons.swap_calls_rounded,
        color: AppColors.primaryBlue,
        badgeCount: summary.activeBackupMatchesCount,
        onTap: () => setState(() => _selectedIndex = 3),
      ),
      QuickActionTile(
        key: const Key('qa_rewards'),
        label: 'Rewards',
        subtitle: '${summary.rewardPoints} pts',
        icon: Icons.emoji_events_outlined,
        color: AppColors.warning,
        onTap: _openRewards,
      ),
      QuickActionTile(
        key: const Key('qa_profile'),
        label: 'Profile',
        subtitle: 'Stats & history',
        icon: Icons.person_outline_rounded,
        color: const Color(0xFF38BDF8),
        onTap: () => setState(() => _selectedIndex = 4),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        mainAxisExtent: 74,
      ),
      itemBuilder: (_, index) => actions[index],
    );
  }

  Widget _buildUpcomingRides(DashboardSummary summary) {
    if (summary.upcomingRides.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.directions_car_outlined,
              size: 44,
              color: AppColors.textMuted,
            ),
            const SizedBox(height: 12),
            const Text(
              'No upcoming rides yet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Create or join a ride, or launch the controlled Jury Demo to see Smart Backup Matching in action.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: _openCreateRideTab,
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Create Ride'),
                ),
                OutlinedButton.icon(
                  onPressed: _busyDemo
                      ? null
                      : () => _runJuryDemo(groupFallbackOnly: false),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                  ),
                  icon: const Icon(Icons.science_outlined, size: 18),
                  label: const Text('Jury Demo'),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < summary.upcomingRides.length; i++) ...[
          RideCard(
            ride: summary.upcomingRides[i],
            onTap: () => _openRideDetails(summary.upcomingRides[i]),
          ),
          if (i != summary.upcomingRides.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildScoreHistoryList(List<ReliabilityScoreLog> logs) {
    return Column(
      children: [
        for (final log in logs) ...[
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(
                radius: 18,
                backgroundColor: log.scoreDelta >= 0
                    ? AppColors.successBg
                    : AppColors.errorBg,
                child: Text(
                  log.scoreDelta >= 0
                      ? '+${log.scoreDelta}'
                      : '${log.scoreDelta}',
                  style: TextStyle(
                    color: log.scoreDelta >= 0
                        ? AppColors.success
                        : AppColors.error,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                log.reason,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                '${log.previousScore} → ${log.newScore}/100 • ${formatRelativeTime(log.createdAt)}',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11.5,
                ),
              ),
              trailing: log.isDemoData
                  ? const DemoDataBadge(label: 'DEMO')
                  : null,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildProfileTab() {
    if (_loading && _summary == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryBlue),
      );
    }

    if (_error != null && _summary == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                color: AppColors.error,
                size: 42,
              ),
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _loadDashboard,
                style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final summary = _summary!;
    final initials = summary.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .take(2)
        .map((s) => s[0].toUpperCase())
        .join();

    return RefreshIndicator(
      onRefresh: () => _loadDashboard(silent: true),
      color: AppColors.primaryBlue,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.brandNavy,
                        child: Text(
                          initials.isEmpty ? 'TX' : initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        summary.fullName,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        summary.email,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.brandNavy.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          summary.role == UserRole.driver
                              ? 'Driver Account'
                              : 'Passenger Account',
                          style: const TextStyle(
                            color: AppColors.accentBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: _openEditProfile,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 40),
                        ),
                        icon: const Icon(Icons.edit_outlined, size: 17),
                        label: const Text('Edit Profile'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ReliabilityScoreCard(
                  score: summary.reliabilityScore,
                  status: summary.reliabilityStatus,
                  totalHistoryRides: summary.totalHistoryRides,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: StatMetricCard(
                        label: 'Completed',
                        value: summary.completedRides,
                        icon: Icons.task_alt_rounded,
                        accentColor: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: StatMetricCard(
                        label: 'Cancelled',
                        value: summary.cancelledRides,
                        icon: Icons.cancel_outlined,
                        accentColor: AppColors.error,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: StatMetricCard(
                        label: 'No-Shows',
                        value: summary.noShowCount,
                        icon: Icons.person_off_outlined,
                        accentColor: AppColors.warning,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _profileInfoTile(
                  Icons.person_outline_rounded,
                  'Full Name',
                  summary.fullName,
                ),
                _profileInfoTile(
                  Icons.email_outlined,
                  'Email',
                  summary.email,
                ),
                _profileInfoTile(
                  Icons.phone_outlined,
                  'Phone',
                  summary.phone.isNotEmpty ? summary.phone : 'Not provided',
                ),
                if (summary.scoreHistory.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildSectionTitle('Reliability Score History'),
                  const SizedBox(height: 10),
                  _buildScoreHistoryList(summary.scoreHistory),
                ],
                const SizedBox(height: 18),
                if (widget.onSignOut != null)
                  OutlinedButton.icon(
                    onPressed: _signingOut ? null : _confirmSignOut,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.errorBorder),
                    ),
                    icon: const Icon(Icons.logout_rounded, size: 19),
                    label: const Text('Sign Out'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _profileInfoTile(IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColors.accentBlue),
        title: Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
