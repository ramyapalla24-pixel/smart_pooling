// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:smart_pooling_client/smart_pooling_client.dart';

import '../../services/trackshowx_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';
import '../dashboard/dashboard_widgets.dart';

/// PAGE 5: SMART BACKUP MATCHING & GROUP FALLBACK
///
/// The core innovation of TrackShowX:
/// - Detects confirmed driver cancellations
/// - Ranks alternative drivers by route, timing, availability & reliability
/// - Allows passengers to accept or decline replacements (never auto-confirms)
/// - Activates Group Fallback respecting vehicle capacity when no direct
///   driver exists
/// - Includes controlled Jury Demo Mode triggers clearly marked DEMO DATA
class SmartBackupScreen extends StatefulWidget {
  final int? originalRideId;
  final VoidCallback? onChanged;
  final bool embedded;

  const SmartBackupScreen({
    super.key,
    this.originalRideId,
    this.onChanged,
    this.embedded = false,
  });

  @override
  State<SmartBackupScreen> createState() => _SmartBackupScreenState();
}

class _SmartBackupScreenState extends State<SmartBackupScreen> {
  BackupMatchingOverview? _overview;
  bool _loading = true;
  bool _busyAction = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await TrackShowXService.getBackupMatchingOverview(
        originalRideId: widget.originalRideId,
      );
      if (!mounted) return;
      setState(() {
        _overview = data;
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

  Future<void> _runDemo({required bool groupFallbackOnly}) async {
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.loadJuryDemoScenario(
        groupFallbackOnly: groupFallbackOnly,
      );
      if (!mounted) return;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            groupFallbackOnly
                ? 'DEMO: Group Fallback scenario activated (no direct match).'
                : 'DEMO: Driver cancelled! 3 ranked backup drivers ready.',
          ),
        ),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _clearDemo() async {
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.clearJuryDemo();
      if (!mounted) return;
      widget.onChanged?.call();
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Demo records cleared.')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _acceptBackup(BackupMatch match) async {
    final id = match.id;
    if (id == null) return;
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.acceptBackupMatch(matchId: id);
      if (!mounted) return;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Replacement confirmed with ${match.candidateDriverName}!',
          ),
        ),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _rejectBackup(BackupMatch match) async {
    final id = match.id;
    if (id == null) return;
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.rejectBackupMatch(matchId: id);
      if (!mounted) return;
      widget.onChanged?.call();
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _acceptGroup(GroupFallbackRide group) async {
    final id = group.id;
    if (id == null) return;
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.acceptGroupFallback(fallbackId: id);
      if (!mounted) return;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Group Fallback ride confirmed with ${group.suggestedDriverName}!',
          ),
        ),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _rejectGroup(GroupFallbackRide group) async {
    final id = group.id;
    if (id == null) return;
    setState(() => _busyAction = true);
    try {
      await TrackShowXService.rejectGroupFallback(fallbackId: id);
      if (!mounted) return;
      widget.onChanged?.call();
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(formatDashboardError(e))),
      );
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildContent();
    if (widget.embedded) return content;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Smart Backup Matching'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: content,
    );
  }

  Widget _buildContent() {
    if (_loading && _overview == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryBlue),
      );
    }
    if (_error != null && _overview == null) {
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

    final overview = _overview!;

    return RefreshIndicator(
      onRefresh: _load,
      color: AppColors.primaryBlue,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeroCard(overview),
                const SizedBox(height: 14),
                _buildJuryControls(overview),
                const SizedBox(height: 16),
                _buildProgressTracker(overview),
                if (overview.latestCancellation != null) ...[
                  const SizedBox(height: 16),
                  _buildCancellationCard(overview.latestCancellation!),
                ],
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: AppColors.accentBlue,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Ranked Replacement Drivers',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (overview.hasDemoData) const DemoDataBadge(),
                  ],
                ),
                const SizedBox(height: 10),
                if (overview.suggestions.isEmpty)
                  _emptyBox(
                    icon: Icons.groups_rounded,
                    title: overview.groupFallbacks.isNotEmpty
                        ? 'No individual backup driver available'
                        : 'No active backup search yet',
                    subtitle: overview.groupFallbacks.isNotEmpty
                        ? 'TrackShowX automatically activated Group Fallback below to keep you moving.'
                        : 'When a confirmed driver cancels — or when you launch the Jury Demo above — ranked replacements appear here.',
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < overview.suggestions.length; i++) ...[
                        _buildSuggestionCard(overview.suggestions[i], i + 1),
                        if (i != overview.suggestions.length - 1)
                          const SizedBox(height: 12),
                      ],
                    ],
                  ),
                const SizedBox(height: 24),
                const Row(
                  children: [
                    Icon(
                      Icons.groups_rounded,
                      color: AppColors.warning,
                      size: 21,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Group Fallback Proposals',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (overview.groupFallbacks.isEmpty)
                  _emptyBox(
                    icon: Icons.airport_shuttle_outlined,
                    title: 'No group fallback needed',
                    subtitle:
                        'If no single backup driver is available, commuters on the same corridor are grouped into a shared fallback vehicle.',
                  )
                else
                  Column(
                    children: [
                      for (final g in overview.groupFallbacks) ...[
                        _buildGroupFallbackCard(g),
                        const SizedBox(height: 12),
                      ],
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard(BackupMatchingOverview overview) {
    final (label, color) = switch (overview.status) {
      BackupMatchStatus.accepted => (
        'Replacement Confirmed',
        AppColors.success,
      ),
      BackupMatchStatus.suggested => (
        'Ranked Backups Ready',
        AppColors.accentBlue,
      ),
      BackupMatchStatus.groupFallback => (
        'Group Fallback Active',
        AppColors.warning,
      ),
      BackupMatchStatus.noMatch => ('No Direct Match Found', AppColors.error),
      BackupMatchStatus.resolved => ('Resolved', AppColors.success),
      BackupMatchStatus.rejected => ('Declined', AppColors.textSecondary),
      BackupMatchStatus.searching => (
        'Standby & Monitoring',
        AppColors.accentBlue,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryBlue.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.swap_calls_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TrackShowX Rescue Engine',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Ranks drivers by Route (40%), Timing (30%), Reliability (25%) & Seats (5%). Requires passenger acceptance before confirming.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: color.withValues(alpha: 0.65)),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: color == AppColors.accentBlue
                          ? Colors.white
                          : color,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJuryControls(BackupMatchingOverview overview) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.science_outlined,
                size: 17,
                color: AppColors.accentBlue,
              ),
              SizedBox(width: 8),
              Text(
                'Hackathon Jury Demo Controls',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 8),
              DemoDataBadge(label: 'DEMO MODE'),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                key: const Key('jury_demo_backups_button'),
                onPressed: _busyAction
                    ? null
                    : () => _runDemo(groupFallbackOnly: false),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                icon: const Icon(Icons.flash_on_rounded, size: 17),
                label: const Text('Simulate Driver Cancel + Backups'),
              ),
              OutlinedButton.icon(
                key: const Key('jury_demo_group_button'),
                onPressed: _busyAction
                    ? null
                    : () => _runDemo(groupFallbackOnly: true),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                icon: const Icon(Icons.groups_rounded, size: 17),
                label: const Text('Simulate Group Fallback'),
              ),
              if (overview.hasDemoData)
                TextButton(
                  onPressed: _busyAction ? null : _clearDemo,
                  child: const Text('Clear Demo'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressTracker(BackupMatchingOverview overview) {
    final step1Done =
        overview.latestCancellation != null ||
        overview.suggestions.isNotEmpty ||
        overview.groupFallbacks.isNotEmpty;
    final step2Done =
        overview.suggestions.isNotEmpty || overview.groupFallbacks.isNotEmpty;
    final step3Done = overview.status == BackupMatchStatus.accepted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          _stepNode('1. Cancel\nDetected', step1Done),
          _stepLine(step2Done),
          _stepNode('2. Backups /\nGrouping', step2Done),
          _stepLine(step3Done),
          _stepNode('3. User\nConfirmed', step3Done),
        ],
      ),
    );
  }

  Widget _stepNode(String label, bool done) {
    final color = done ? AppColors.success : AppColors.textMuted;
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: done ? AppColors.successBg : AppColors.surfaceAlt,
            child: Icon(
              done ? Icons.check_rounded : Icons.circle_outlined,
              size: 15,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: done ? AppColors.textPrimary : AppColors.textMuted,
              fontSize: 11,
              fontWeight: done ? FontWeight.w600 : FontWeight.w400,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepLine(bool active) {
    return Container(
      width: 22,
      height: 2,
      margin: const EdgeInsets.only(bottom: 24),
      color: active ? AppColors.success : AppColors.border,
    );
  }

  Widget _buildCancellationCard(RideCancellation c) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.errorBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.errorBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.cancel_rounded, color: AppColors.error, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${c.pickupLocation} → ${c.destination}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (c.isDemoData) const DemoDataBadge(label: 'DEMO'),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${c.reason} • Reliability impact: ${c.scoreDelta >= 0 ? '+${c.scoreDelta}' : c.scoreDelta} pts',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(BackupMatch match, int rank) {
    final isAccepted = match.status == BackupMatchStatus.accepted;
    final isRejected = match.status == BackupMatchStatus.rejected;
    final isResolved = match.status == BackupMatchStatus.resolved;

    final badgeColor = isAccepted
        ? AppColors.success
        : isRejected
        ? AppColors.error
        : AppColors.accentBlue;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isAccepted ? AppColors.success : AppColors.border,
          width: isAccepted ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.brandNavy,
                child: Text(
                  '#$rank',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          match.candidateDriverName,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (match.isDemoData)
                          const DemoDataBadge(label: 'DEMO'),
                      ],
                    ),
                    Text(
                      match.vehicleDetails ??
                          vehicleTypeLabel(match.vehicleType),
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: badgeColor.withValues(alpha: 0.5)),
                ),
                child: Column(
                  children: [
                    Text(
                      '${match.matchScore}%',
                      style: TextStyle(
                        color: badgeColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'MATCH',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${match.pickupLocation} → ${match.destination}',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            match.matchReason,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: [
              _scorePill(
                'Route',
                '${match.routeMatchScore}%',
                AppColors.accentBlue,
              ),
              _scorePill(
                'Timing',
                '${match.timingMatchScore}%',
                AppColors.warning,
              ),
              _scorePill(
                'Reliability',
                '${match.candidateReliabilityScore}/100',
                AppColors.success,
              ),
              _scorePill(
                'Seats',
                '${match.availableSeats} free',
                const Color(0xFF818CF8),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (isAccepted)
            const Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 18,
                ),
                SizedBox(width: 6),
                Text(
                  'Replacement Confirmed — Added to My Rides',
                  style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          else if (isRejected || isResolved)
            Text(
              isRejected ? 'Declined by you' : 'Superseded by accepted match',
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 12.5,
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busyAction ? null : () => _acceptBackup(match),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 40),
                    ),
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text('Accept Backup'),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: _busyAction ? null : () => _rejectBackup(match),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                  ),
                  child: const Text('Decline'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildGroupFallbackCard(GroupFallbackRide group) {
    final isAccepted = group.status == BackupMatchStatus.accepted;
    final isRejected = group.status == BackupMatchStatus.rejected;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isAccepted
              ? AppColors.success
              : AppColors.warning.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.groups_rounded,
                  color: AppColors.warning,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          group.suggestedDriverName,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.5,
                          ),
                        ),
                        if (group.isDemoData)
                          const DemoDataBadge(label: 'DEMO'),
                      ],
                    ),
                    Text(
                      '${group.vehicleDetails ?? 'Shared Vehicle'} • Reliability ${group.suggestedDriverReliabilityScore}/100',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${group.pickupCorridor} → ${group.destinationCorridor}',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Departure: ${formatRideDate(group.scheduledAt)} at ${formatRideTime(group.scheduledAt)}',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Grouped Commuters (${group.memberCount}/${group.vehicleCapacity} capacity): ${group.memberNamesCsv}',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          if (isAccepted)
            const Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 18,
                ),
                SizedBox(width: 6),
                Text(
                  'Group Ride Confirmed — Added to My Rides',
                  style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          else if (isRejected)
            const Text(
              'Declined by you',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
            )
          else
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busyAction ? null : () => _acceptGroup(group),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 40),
                    ),
                    icon: const Icon(Icons.group_add_rounded, size: 18),
                    label: const Text('Accept Group Ride'),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: _busyAction ? null : () => _rejectGroup(group),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                  ),
                  child: const Text('Decline'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _scorePill(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyBox({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 36, color: AppColors.textMuted),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
