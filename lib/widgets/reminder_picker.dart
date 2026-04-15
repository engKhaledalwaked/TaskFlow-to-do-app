import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';

class ReminderPicker extends StatelessWidget {
  const ReminderPicker({
    super.key,
    required this.reminderOffset,
    required this.onChanged,
  });

  final Duration? reminderOffset;
  final ValueChanged<Duration?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Helper to format duration for display
    String formatDuration(Duration duration) {
      if (duration.inMinutes == 0) return l10n.atTimeOfEvent;
      if (duration.inMinutes < 60) {
        return '${duration.inMinutes} ${l10n.minutesBefore}';
      }
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;
      if (minutes == 0) {
        return '$hours ${l10n.hoursBefore}';
      }
      return '$hours ${l10n.hoursAnd} $minutes ${l10n.minutesBefore}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.reminder,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[800] : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Duration?>(
              value: _getDropdownValue(reminderOffset),
              isExpanded: true,
              hint: Text(
                l10n.noReminder,
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              icon: Icon(
                Icons.notifications_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              items: [
                DropdownMenuItem(value: null, child: Text(l10n.noReminder)),
                DropdownMenuItem(
                  value: Duration.zero,
                  child: Text(l10n.atTimeOfEvent),
                ),
                DropdownMenuItem(
                  value: const Duration(minutes: 5),
                  child: Text('5 ${l10n.minutesBefore}'),
                ),
                DropdownMenuItem(
                  value: const Duration(minutes: 15),
                  child: Text('15 ${l10n.minutesBefore}'),
                ),
                DropdownMenuItem(
                  value: const Duration(minutes: 30),
                  child: Text('30 ${l10n.minutesBefore}'),
                ),
                DropdownMenuItem(
                  value: const Duration(hours: 1),
                  child: Text('1 ${l10n.hourBefore}'),
                ),
                DropdownMenuItem(
                  value: const Duration(days: -1), // Special value for custom
                  child: Row(
                    children: [
                      Text(l10n.custom),
                      if (reminderOffset != null &&
                          !_isStandardDuration(reminderOffset!))
                        Text(
                          ' (${formatDuration(reminderOffset!)})',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                    ],
                  ),
                ),
              ],
              onChanged: (value) async {
                if (value == const Duration(days: -1)) {
                  // Show custom picker
                  final customDuration = await _showCustomPicker(
                    context,
                    reminderOffset,
                  );
                  if (customDuration != null) {
                    onChanged(customDuration);
                  }
                } else {
                  onChanged(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  // Helper to map current offset to dropdown values
  Duration? _getDropdownValue(Duration? offset) {
    if (offset == null) return null;
    if (offset == Duration.zero) return Duration.zero;
    if (offset == const Duration(minutes: 5)) return const Duration(minutes: 5);
    if (offset == const Duration(minutes: 15))
      return const Duration(minutes: 15);
    if (offset == const Duration(minutes: 30))
      return const Duration(minutes: 30);
    if (offset == const Duration(hours: 1)) return const Duration(hours: 1);

    // If it's a custom value (not in list), return the special "custom" key
    return const Duration(days: -1);
  }

  bool _isStandardDuration(Duration d) {
    return d == Duration.zero ||
        d == const Duration(minutes: 5) ||
        d == const Duration(minutes: 15) ||
        d == const Duration(minutes: 30) ||
        d == const Duration(hours: 1);
  }

  Future<Duration?> _showCustomPicker(
    BuildContext context,
    Duration? current,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    // Simple dialog with a TimePicker-like interface or number inputs could work.
    // For simplicity, let's use a dialog with number selector for minutes/hours.

    int selectedMinutes = current?.inMinutes ?? 10;

    return showDialog<Duration>(
      context: context,
      builder: (context) {
        int tempMinutes = selectedMinutes;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(l10n.customReminder),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.minutesBefore),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (tempMinutes > 1) {
                            setState(() => tempMinutes--);
                          }
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      Text(
                        '$tempMinutes',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => tempMinutes++);
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Quick add buttons
                  Wrap(
                    spacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('+5'),
                        onPressed: () => setState(() => tempMinutes += 5),
                      ),
                      ActionChip(
                        label: const Text('+10'),
                        onPressed: () => setState(() => tempMinutes += 10),
                      ),
                      ActionChip(
                        label: const Text('+60'),
                        onPressed: () => setState(() => tempMinutes += 60),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.cancel),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pop(context, Duration(minutes: tempMinutes)),
                  child: Text(l10n.ok),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
