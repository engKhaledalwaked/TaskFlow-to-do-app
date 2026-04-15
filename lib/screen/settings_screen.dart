import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/habit_provider.dart';
import 'package:to_do/providers/locale_provider.dart';
import 'package:to_do/providers/theme_provider.dart';
import 'package:to_do/services/habit_reminder_service.dart';
import 'package:to_do/services/notification_service.dart';
import 'package:to_do/screen/categories_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = false;
  bool _habitRemindersEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkNotificationPermission();
    _checkHabitReminders();
  }

  Future<void> _checkHabitReminders() async {
    final enabled = await HabitReminderService().isEnabled();
    setState(() {
      _habitRemindersEnabled = enabled;
    });
  }

  Future<void> _checkNotificationPermission() async {
    try {
      await NotificationService().initialize();
      final isEnabled = await NotificationService().areNotificationsEnabled();

      if (!mounted) return;
      setState(() {
        _notificationsEnabled = isEnabled;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = false;
      });
    }
  }

  Future<void> _toggleNotifications(bool value) async {
    final l10n = AppLocalizations.of(context)!;
    if (value) {
      await NotificationService().initialize();
      final granted = await NotificationService().requestPermissions();
      setState(() {
        _notificationsEnabled = granted;
      });
      if (granted) {
        _showSnackBar(l10n.notificationsEnabled);
      } else {
        _showSnackBar(l10n.permissionDenied);
      }
    } else {
      await NotificationService().cancelAllNotifications();
      setState(() {
        _notificationsEnabled = false;
      });
      _showSnackBar(l10n.notificationsDisabled);
    }
  }

  void _showLanguageDialog(
    BuildContext context,
    LocaleProvider localeProvider,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(l10n.language),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Text('🇺🇸', style: TextStyle(fontSize: 24)),
                title: Text(l10n.english),
                trailing: !localeProvider.isArabic
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  localeProvider.setLocale(const Locale('en'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Text('🇸🇦', style: TextStyle(fontSize: 24)),
                title: Text(l10n.arabic),
                trailing: localeProvider.isArabic
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  localeProvider.setLocale(const Locale('ar'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settings,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 28),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Categories Section
          _buildSectionHeader(l10n.categories, Icons.category_outlined),
          const SizedBox(height: 12),
          _buildSettingsCard(
            child: _buildSettingsTile(
              icon: Icons.edit_attributes_outlined,
              iconColor: Colors.deepOrange,
              title: l10n.manageCategories,
              subtitle: l10n.addCategory,
              trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CategoriesScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Appearance Section
          _buildSectionHeader(l10n.appearance, Icons.palette_outlined),
          const SizedBox(height: 12),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSettingsTile(
                  icon: Icons.dark_mode,
                  iconColor: Colors.indigo,
                  title: l10n.darkMode,
                  subtitle: isDark
                      ? l10n.currentlyDarkTheme
                      : l10n.currentlyLightTheme,
                  trailing: Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (_) => themeProvider.toggleTheme(),
                    activeColor: colorScheme.primary,
                  ),
                ),
                Divider(
                  height: 1,
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                ),
                Consumer<LocaleProvider>(
                  builder: (context, localeProvider, _) {
                    return _buildSettingsTile(
                      icon: Icons.language,
                      iconColor: Colors.teal,
                      title: l10n.language,
                      subtitle: localeProvider.isArabic
                          ? l10n.arabic
                          : l10n.english,
                      trailing: Icon(
                        Icons.chevron_right,
                        color: Colors.grey[400],
                      ),
                      onTap: () =>
                          _showLanguageDialog(context, localeProvider, l10n),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Notifications Section
          _buildSectionHeader(l10n.notifications, Icons.notifications_outlined),
          const SizedBox(height: 12),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSettingsTile(
                  icon: Icons.notifications_active,
                  iconColor: Colors.orange,
                  title: l10n.taskReminders,
                  subtitle: l10n.getNotifiedWhenDue,
                  trailing: Switch(
                    value: _notificationsEnabled,
                    onChanged: _toggleNotifications,
                    activeColor: colorScheme.primary,
                  ),
                ),
                Divider(
                  height: 1,
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                ),

                _buildSettingsTile(
                  icon: Icons.notifications,
                  iconColor: Colors.green,
                  title: l10n.testNotification,
                  subtitle: l10n.tapToTest,
                  trailing: Icon(Icons.play_arrow, color: colorScheme.primary),
                  onTap: () async {
                    await NotificationService().showTestNotification(
                      title: l10n.testNotificationTitle,
                      body: l10n.testNotificationBody,
                    );
                    _showSnackBar(l10n.testNotificationSent);
                  },
                ),
                Divider(
                  height: 1,
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                ),
                _buildSettingsTile(
                  icon: Icons.psychology,
                  iconColor: Colors.purple,
                  title: l10n.habitReminders,
                  subtitle: l10n.habitRemindersDesc,
                  trailing: Switch(
                    value: _habitRemindersEnabled,
                    onChanged: (value) async {
                      final habitProvider = context.read<HabitProvider>();
                      await HabitReminderService().setEnabled(value);
                      setState(() {
                        _habitRemindersEnabled = value;
                      });
                      if (value) {
                        await HabitReminderService().scheduleHabitReminders(
                          habits: habitProvider.habits,
                          l10n: l10n,
                        );
                        _showSnackBar(l10n.habitRemindersEnabled);
                      } else {
                        await HabitReminderService().cancelHabitReminders(
                          habits: habitProvider.habits,
                        );
                        _showSnackBar(l10n.habitRemindersDisabled);
                      }
                    },
                    activeColor: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // About Section
          _buildSectionHeader(l10n.about, Icons.info_outline),
          const SizedBox(height: 12),
          _buildSettingsCard(
            child: Column(
              children: [
                _buildSettingsTile(
                  icon: Icons.info,
                  iconColor: Colors.blue,
                  title: l10n.appVersion,
                  subtitle: '1.0.0',
                  trailing: null,
                ),
                Divider(
                  height: 1,
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                ),
                _buildSettingsTile(
                  icon: Icons.code,
                  iconColor: Colors.purple,
                  title: l10n.developer,
                  subtitle: l10n.developerName,
                  trailing: null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsCard({required Widget child}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[500], fontSize: 13),
      ),
      trailing: trailing,
    );
  }
}
