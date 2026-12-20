// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/ride_formatters.dart';

/// Emergency / SOS safety center connected to Serverpod's alert logging.
class EmergencySosScreen extends StatefulWidget {
  final VoidCallback? onAlertLogged;
  const EmergencySosScreen({super.key, this.onAlertLogged});

  @override
  State<EmergencySosScreen> createState() => _EmergencySosScreenState();
}

class _EmergencySosScreenState extends State<EmergencySosScreen> {
  final _locationController = TextEditingController();
  final _messageController = TextEditingController();
  bool _sending = false;
  bool _alertSent = false;
  String? _error;

  @override
  void dispose() {
    _locationController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendSos() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.errorBorder),
        ),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.error),
            SizedBox(width: 8),
            Text('Trigger SOS Alert?'),
          ],
        ),
        content: const Text(
          'This logs a high-priority safety alert in your Smart Pooling account. '
          'If you are in immediate danger, also call local emergency services directly.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: AppColors.error,
              foregroundColor: const Color(0xFF450A0A),
            ),
            child: const Text('Send SOS'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _sending = true;
      _error = null;
      _alertSent = false;
    });
    try {
      await DashboardService.triggerEmergencyAlert(
        location: _locationController.text,
        message: _messageController.text,
      );
      if (!mounted) return;
      widget.onAlertLogged?.call();
      setState(() {
        _sending = false;
        _alertSent = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatDashboardError(e);
        _sending = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Emergency / SOS')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.errorBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.errorBorder),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.sos_rounded,
                        color: AppColors.error,
                        size: 52,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Safety & Emergency Support',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Log an urgent safety alert with your current location details or reach emergency helplines immediately.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: _locationController,
                        enabled: !_sending,
                        decoration: const InputDecoration(
                          labelText: 'Current Location / Landmark (Optional)',
                          prefixIcon: Icon(Icons.my_location_rounded),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _messageController,
                        enabled: !_sending,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Message (Optional)',
                          hintText: 'Share vehicle plate or brief details...',
                          prefixIcon: Icon(Icons.message_outlined),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_error != null) ...[
                        Text(
                          _error!,
                          style: const TextStyle(color: AppColors.error),
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (_alertSent) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: AppColors.successBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.successBorder),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.success,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'SOS alert logged in your notifications. Stay safe and contact emergency services if needed.',
                                  style: TextStyle(
                                    color: AppColors.success,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      FilledButton.icon(
                        onPressed: _sending ? null : _sendSos,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.error,
                          foregroundColor: const Color(0xFF450A0A),
                        ),
                        icon: _sending
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF450A0A),
                                ),
                              )
                            : const Icon(Icons.sos_rounded),
                        label: Text(
                          _sending ? 'Sending Alert...' : 'Trigger SOS Alert',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Emergency Helplines',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                _helplineTile('National Emergency', '112', Icons.call_rounded),
                _helplineTile('Police', '100', Icons.local_police_outlined),
                _helplineTile(
                  'Medical / Ambulance',
                  '108',
                  Icons.local_hospital_outlined,
                ),
                _helplineTile(
                  'Women Safety Helpline',
                  '1091',
                  Icons.shield_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _helplineTile(String title, String number, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.error, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
