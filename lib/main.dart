import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:to_do/core/theme/app_theme.dart';
import 'package:to_do/models/category.dart';
import 'package:to_do/models/habit.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/providers/category_provider.dart';
import 'package:to_do/providers/habit_provider.dart';
import 'package:to_do/providers/locale_provider.dart';
import 'package:to_do/providers/task_provider.dart';
import 'package:to_do/providers/theme_provider.dart';
import 'package:to_do/providers/user_profile_provider.dart';
import 'package:to_do/screen/main_navigation_screen.dart';
import 'package:to_do/services/notification_service.dart';
import 'package:to_do/services/widget_service.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/data/duration_adapter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await _initializeApp();
    runApp(const MyApp());
  } catch (error, stackTrace) {
    debugPrint('Application startup failed: $error');
    debugPrintStack(stackTrace: stackTrace);
    runApp(const StartupErrorApp());
  }
}

Future<void> _initializeApp() async {
  // Initialize Hive
  await Hive.initFlutter('to_do_app');
  _registerHiveAdapters();

  await Hive.openBox<Task>('tasksBox');
  await Hive.openBox<Habit>('habitsBox');
  await Hive.openBox<Category>('categoriesBox');

  // Initialize notifications and home widget integrations.
  await NotificationService().initialize();
  await WidgetService.initialize();
  await WidgetService.updateWidget();
}

void _registerHiveAdapters() {
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter<Task>(TaskAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter<Category>(CategoryAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter<SubTask>(SubTaskAdapter());
  }
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter<RecurrenceType>(RecurrenceTypeAdapter());
  }
  if (!Hive.isAdapterRegistered(4)) {
    Hive.registerAdapter<Habit>(HabitAdapter());
  }
  if (!Hive.isAdapterRegistered(5)) {
    Hive.registerAdapter<TaskPriority>(TaskPriorityAdapter());
  }
  if (!Hive.isAdapterRegistered(20)) {
    Hive.registerAdapter<Duration>(DurationAdapter());
  }
}

class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.error_outline, size: 56, color: Colors.red),
                SizedBox(height: 12),
                Text(
                  'Failed to initialize the app.\nPlease restart and try again.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => HabitProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => UserProfileProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()..initialize()),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,

            // Localization
            locale: localeProvider.locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            home: const MainNavigationScreen(),
          );
        },
      ),
    );
  }
}
