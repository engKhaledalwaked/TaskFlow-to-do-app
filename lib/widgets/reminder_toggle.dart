import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/services/notification_service.dart';

class ReminderToggle extends StatefulWidget {
  const ReminderToggle({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  final bool enabled;
  final Function(bool) onChanged;

  @override
  State<ReminderToggle> createState() => _ReminderToggleState();
}

class _ReminderToggleState extends State<ReminderToggle> {
  bool _isLoading = false;

  Future<void> _handleToggle(bool value) async {
    if (value) {
      setState(() => _isLoading = true);

      // Request permission with dialog
      final granted = await _requestPermissionWithDialog();

      setState(() => _isLoading = false);

      if (granted) {
        widget.onChanged(true);
      } else {
        // Show message that permission is required
        _showPermissionDeniedDialog();
      }
    } else {
      widget.onChanged(false);
    }
  }

  Future<bool> _requestPermissionWithDialog() async {
    final l10n = AppLocalizations.of(context)!;

    // Show explanation dialog first
    final shouldRequest = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.notifications_active,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Text(l10n.enableReminders),
          ],
        ),
        content: Text(l10n.enableRemindersDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.notNow),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.enable),
          ),
        ],
      ),
    );

    if (shouldRequest != true) return false;

    // Request actual permission
    final granted = await NotificationService().requestPermissions();
    return granted;
  }

  void _showPermissionDeniedDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.warning, color: Colors.orange),
            const SizedBox(width: 12),
            Text(l10n.permissionRequired),
          ],
        ),
        content: Text(l10n.notificationsDisabledDesc),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: widget.enabled
            ? colorScheme.primary.withValues(alpha: 0.1)
            : (isDark ? Colors.grey[850] : Colors.grey[100]),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.enabled ? colorScheme.primary : Colors.grey.shade400,
          width: widget.enabled ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: widget.enabled
                  ? colorScheme.primary
                  : (isDark ? Colors.grey[700] : Colors.grey[300]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.notifications_active,
              color: widget.enabled ? Colors.white : Colors.grey[600],
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.reminder,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.enabled ? l10n.notify15MinBefore : l10n.noReminderSet,
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.enabled
                        ? colorScheme.primary
                        : Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          if (_isLoading)
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Switch(
              value: widget.enabled,
              onChanged: _handleToggle,
              activeColor: colorScheme.primary,
            ),
        ],
      ),
    );
  }
}
