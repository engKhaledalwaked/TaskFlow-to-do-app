import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/screen/habits_screen.dart';
import 'package:to_do/screen/my_day_screen.dart';
import 'package:to_do/screen/profile_screen.dart';
import 'package:to_do/screen/settings_screen.dart';
import 'package:to_do/widgets/drawer/drawer_items.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
                : [const Color(0xFF4C69D8), const Color(0xFFA96BB7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 100),
            CircleAvatar(
              backgroundImage: const NetworkImage(
                'https://c4.wallpaperflare.com/wallpaper/865/301/276/anime-solo-leveling-sung-jin-woo-hd-wallpaper-preview.jpg',
              ),
              radius: 50,
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(height: 15),
            Text(
              l10n.developerName,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              l10n.flutterDeveloper,
              style: TextStyle(fontSize: 18, color: Colors.grey[400]),
            ),
            const SizedBox(height: 60),

            DrawerItems(
              drawerIcon: Icons.wb_sunny,
              drawerText: l10n.myDay,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyDayScreen()),
                );
              },
            ),
            DrawerItems(
              drawerIcon: Icons.auto_graph,
              drawerText: l10n.habits,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HabitsScreen()),
                );
              },
            ),
            DrawerItems(
              drawerIcon: Icons.person,
              drawerText: l10n.profile,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
            DrawerItems(
              drawerIcon: Icons.settings,
              drawerText: l10n.settings,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
            ),
            DrawerItems(
              drawerIcon: Icons.info,
              drawerText: l10n.about,
              onTap: () {
                Navigator.pop(context);
                showAboutDialog(
                  context: context,
                  applicationName: l10n.appName,
                  applicationVersion: '1.0.0',
                  applicationIcon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
