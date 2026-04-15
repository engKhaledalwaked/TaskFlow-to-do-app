import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Todo App'**
  String get appName;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habits;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @myDay.
  ///
  /// In en, this message translates to:
  /// **'My Day'**
  String get myDay;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @noTasksOnDate.
  ///
  /// In en, this message translates to:
  /// **'No tasks on this date'**
  String get noTasksOnDate;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @currentlyDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Currently using dark theme'**
  String get currentlyDarkTheme;

  /// No description provided for @currentlyLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Currently using light theme'**
  String get currentlyLightTheme;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @taskReminders.
  ///
  /// In en, this message translates to:
  /// **'Task Reminders'**
  String get taskReminders;

  /// No description provided for @getNotifiedWhenDue.
  ///
  /// In en, this message translates to:
  /// **'Get notified when tasks are due'**
  String get getNotifiedWhenDue;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get reminderTime;

  /// No description provided for @minutesBefore.
  ///
  /// In en, this message translates to:
  /// **'minutes before'**
  String get minutesBefore;

  /// No description provided for @minutesBeforeTask.
  ///
  /// In en, this message translates to:
  /// **'15 minutes before task'**
  String get minutesBeforeTask;

  /// No description provided for @testNotification.
  ///
  /// In en, this message translates to:
  /// **'Test Notification'**
  String get testNotification;

  /// No description provided for @tapToTest.
  ///
  /// In en, this message translates to:
  /// **'Tap to test if notifications work'**
  String get tapToTest;

  /// No description provided for @notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled'**
  String get notificationsEnabled;

  /// No description provided for @notificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications disabled'**
  String get notificationsDisabled;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission denied'**
  String get permissionDenied;

  /// No description provided for @testNotificationSent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent!'**
  String get testNotificationSent;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon!'**
  String get comingSoon;

  /// No description provided for @cannotSelectPastTime.
  ///
  /// In en, this message translates to:
  /// **'Cannot select a time in the past'**
  String get cannotSelectPastTime;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersion;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @developerName.
  ///
  /// In en, this message translates to:
  /// **'Khaled'**
  String get developerName;

  /// No description provided for @yourStatistics.
  ///
  /// In en, this message translates to:
  /// **'Your Statistics'**
  String get yourStatistics;

  /// No description provided for @totalTasks.
  ///
  /// In en, this message translates to:
  /// **'Total Tasks'**
  String get totalTasks;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @completionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion Rate'**
  String get completionRate;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get removePhoto;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get editName;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @editHobby.
  ///
  /// In en, this message translates to:
  /// **'Edit Hobby/Job'**
  String get editHobby;

  /// No description provided for @enterYourHobby.
  ///
  /// In en, this message translates to:
  /// **'Enter your hobby or job'**
  String get enterYourHobby;

  /// No description provided for @addHobby.
  ///
  /// In en, this message translates to:
  /// **'Add your hobby or job'**
  String get addHobby;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Please open settings to grant access to photos'**
  String get openSettings;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// No description provided for @updateTask.
  ///
  /// In en, this message translates to:
  /// **'Update Task'**
  String get updateTask;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @enterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your task title'**
  String get enterTitle;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your task description'**
  String get enterDescription;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @myTasks.
  ///
  /// In en, this message translates to:
  /// **'My Tasks'**
  String get myTasks;

  /// No description provided for @tasksCounter.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} tasks'**
  String tasksCounter(int done, int total);

  /// No description provided for @noTasksYet.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasksYet;

  /// No description provided for @startAddingTasks.
  ///
  /// In en, this message translates to:
  /// **'Start adding your tasks!'**
  String get startAddingTasks;

  /// No description provided for @addYourFirstTask.
  ///
  /// In en, this message translates to:
  /// **'Add Your First Task'**
  String get addYourFirstTask;

  /// No description provided for @tasksForToday.
  ///
  /// In en, this message translates to:
  /// **'tasks for today'**
  String get tasksForToday;

  /// No description provided for @allTasksCompleted.
  ///
  /// In en, this message translates to:
  /// **'All tasks completed! 🎉'**
  String get allTasksCompleted;

  /// No description provided for @noTasksForToday.
  ///
  /// In en, this message translates to:
  /// **'No tasks for today'**
  String get noTasksForToday;

  /// No description provided for @recurrence.
  ///
  /// In en, this message translates to:
  /// **'Recurrence'**
  String get recurrence;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @notify15MinBefore.
  ///
  /// In en, this message translates to:
  /// **'Notify 15 min before'**
  String get notify15MinBefore;

  /// No description provided for @noReminderSet.
  ///
  /// In en, this message translates to:
  /// **'No reminder set'**
  String get noReminderSet;

  /// No description provided for @enableReminders.
  ///
  /// In en, this message translates to:
  /// **'Enable Reminders'**
  String get enableReminders;

  /// No description provided for @enableRemindersDesc.
  ///
  /// In en, this message translates to:
  /// **'To send you reminders 15 minutes before your tasks, we need permission to show notifications.\n\nWould you like to enable this?'**
  String get enableRemindersDesc;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @permissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Permission Required'**
  String get permissionRequired;

  /// No description provided for @notificationsDisabledDesc.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. To enable reminders:\n\n1. Open your phone Settings\n2. Go to Apps → Todo App\n3. Enable Notifications'**
  String get notificationsDisabledDesc;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @subtasks.
  ///
  /// In en, this message translates to:
  /// **'Subtasks'**
  String get subtasks;

  /// No description provided for @addSubtask.
  ///
  /// In en, this message translates to:
  /// **'Add subtask...'**
  String get addSubtask;

  /// No description provided for @noSubtasks.
  ///
  /// In en, this message translates to:
  /// **'No subtasks'**
  String get noSubtasks;

  /// No description provided for @newHabit.
  ///
  /// In en, this message translates to:
  /// **'New Habit'**
  String get newHabit;

  /// No description provided for @habitName.
  ///
  /// In en, this message translates to:
  /// **'Habit name'**
  String get habitName;

  /// No description provided for @habitNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Drink water'**
  String get habitNameHint;

  /// No description provided for @chooseEmoji.
  ///
  /// In en, this message translates to:
  /// **'Choose an emoji:'**
  String get chooseEmoji;

  /// No description provided for @goalDaysOptional.
  ///
  /// In en, this message translates to:
  /// **'Goal (days) - optional'**
  String get goalDaysOptional;

  /// No description provided for @goalDaysHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 30, 60, 90'**
  String get goalDaysHint;

  /// No description provided for @noHabitsYet.
  ///
  /// In en, this message translates to:
  /// **'No habits yet'**
  String get noHabitsYet;

  /// No description provided for @startBuildingHabits.
  ///
  /// In en, this message translates to:
  /// **'Start building good habits today!'**
  String get startBuildingHabits;

  /// No description provided for @addYourFirstHabit.
  ///
  /// In en, this message translates to:
  /// **'Add Your First Habit'**
  String get addYourFirstHabit;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best Streak'**
  String get bestStreak;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @daysRemaining.
  ///
  /// In en, this message translates to:
  /// **'{days} days remaining. Keep going! 💪'**
  String daysRemaining(int days);

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'{days} day streak'**
  String dayStreak(int days);

  /// No description provided for @percentThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{percent}% this week'**
  String percentThisWeek(int percent);

  /// No description provided for @goalProgress.
  ///
  /// In en, this message translates to:
  /// **'Goal Progress'**
  String get goalProgress;

  /// No description provided for @achieved.
  ///
  /// In en, this message translates to:
  /// **'🎉 Achieved!'**
  String get achieved;

  /// No description provided for @totalDays.
  ///
  /// In en, this message translates to:
  /// **'Total Days'**
  String get totalDays;

  /// No description provided for @daysTracking.
  ///
  /// In en, this message translates to:
  /// **'Days Tracking'**
  String get daysTracking;

  /// No description provided for @overallRate.
  ///
  /// In en, this message translates to:
  /// **'Overall Rate'**
  String get overallRate;

  /// No description provided for @markAsDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as Done'**
  String get markAsDone;

  /// No description provided for @completedToday.
  ///
  /// In en, this message translates to:
  /// **'Completed Today!'**
  String get completedToday;

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit Habit'**
  String get editHabit;

  /// No description provided for @deleteHabit.
  ///
  /// In en, this message translates to:
  /// **'Delete Habit'**
  String get deleteHabit;

  /// No description provided for @deleteHabitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"? This action cannot be undone.'**
  String deleteHabitConfirm(String title);

  /// No description provided for @started.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String started(String date);

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'⏰ Coming Up Soon!'**
  String get notificationTitle;

  /// No description provided for @notificationBody.
  ///
  /// In en, this message translates to:
  /// **'📝 \"{title}\" starts in 15 minutes. Get ready! 💪'**
  String notificationBody(String title);

  /// No description provided for @notificationTitleSoon.
  ///
  /// In en, this message translates to:
  /// **'⚡ Task Starting Soon!'**
  String get notificationTitleSoon;

  /// No description provided for @notificationBodySoon.
  ///
  /// In en, this message translates to:
  /// **'📝 \"{title}\" starts in {minutes} minutes. Hurry! 🏃'**
  String notificationBodySoon(String title, int minutes);

  /// No description provided for @testNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'🎉 Notifications Working!'**
  String get testNotificationTitle;

  /// No description provided for @testNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'✅ Great! You will receive reminders 15 min before your tasks. Stay productive! 🚀'**
  String get testNotificationBody;

  /// No description provided for @deleteAllTasks.
  ///
  /// In en, this message translates to:
  /// **'Delete All Tasks'**
  String get deleteAllTasks;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields'**
  String get fillAllFields;

  /// No description provided for @flutterDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Flutter Developer'**
  String get flutterDeveloper;

  /// No description provided for @quote1.
  ///
  /// In en, this message translates to:
  /// **'💪 You\'re building something great, one day at a time!'**
  String get quote1;

  /// No description provided for @quote2.
  ///
  /// In en, this message translates to:
  /// **'🔥 Every day you show up, you become stronger!'**
  String get quote2;

  /// No description provided for @quote3.
  ///
  /// In en, this message translates to:
  /// **'🌟 Small steps lead to big changes. Keep going!'**
  String get quote3;

  /// No description provided for @quote4.
  ///
  /// In en, this message translates to:
  /// **'🚀 Your future self will thank you for this!'**
  String get quote4;

  /// No description provided for @quote5.
  ///
  /// In en, this message translates to:
  /// **'💎 Consistency is the key to success!'**
  String get quote5;

  /// No description provided for @quote6.
  ///
  /// In en, this message translates to:
  /// **'🎯 Stay focused, stay committed, stay unstoppable!'**
  String get quote6;

  /// No description provided for @quote7.
  ///
  /// In en, this message translates to:
  /// **'⭐ You\'re doing amazing! Don\'t stop now!'**
  String get quote7;

  /// No description provided for @quote8.
  ///
  /// In en, this message translates to:
  /// **'🌈 Progress, not perfection. You\'re on the right track!'**
  String get quote8;

  /// No description provided for @quote9.
  ///
  /// In en, this message translates to:
  /// **'💥 Champions are made by the battles they win every day!'**
  String get quote9;

  /// No description provided for @quote10.
  ///
  /// In en, this message translates to:
  /// **'🏆 Winners never quit, and you\'re a winner!'**
  String get quote10;

  /// No description provided for @quote11.
  ///
  /// In en, this message translates to:
  /// **'🌱 Growth takes time. Trust the process!'**
  String get quote11;

  /// No description provided for @quote12.
  ///
  /// In en, this message translates to:
  /// **'⚡ Your determination is your superpower!'**
  String get quote12;

  /// No description provided for @quote13.
  ///
  /// In en, this message translates to:
  /// **'🎖️ Discipline today, success tomorrow!'**
  String get quote13;

  /// No description provided for @quote14.
  ///
  /// In en, this message translates to:
  /// **'🌻 Bloom where you are planted. You\'re growing!'**
  String get quote14;

  /// No description provided for @quote15.
  ///
  /// In en, this message translates to:
  /// **'🔑 The secret to success? Never give up!'**
  String get quote15;

  /// No description provided for @quote16.
  ///
  /// In en, this message translates to:
  /// **'🧗 Every mountain top is within reach if you keep climbing!'**
  String get quote16;

  /// No description provided for @quote17.
  ///
  /// In en, this message translates to:
  /// **'🌊 Be like water - persistent and unstoppable!'**
  String get quote17;

  /// No description provided for @quote18.
  ///
  /// In en, this message translates to:
  /// **'🦋 Transformation happens one day at a time!'**
  String get quote18;

  /// No description provided for @quote19.
  ///
  /// In en, this message translates to:
  /// **'🌅 Every sunrise is a new chance to succeed!'**
  String get quote19;

  /// No description provided for @quote20.
  ///
  /// In en, this message translates to:
  /// **'🎨 You are the artist of your own life!'**
  String get quote20;

  /// No description provided for @quote21.
  ///
  /// In en, this message translates to:
  /// **'⚡ You have the power to change your life!'**
  String get quote21;

  /// No description provided for @quote22.
  ///
  /// In en, this message translates to:
  /// **'🔥 Ignite your passion and watch yourself soar!'**
  String get quote22;

  /// No description provided for @quote23.
  ///
  /// In en, this message translates to:
  /// **'💫 Believe in yourself - you\'re capable of amazing things!'**
  String get quote23;

  /// No description provided for @quote24.
  ///
  /// In en, this message translates to:
  /// **'🌠 Dream big, work hard, stay humble!'**
  String get quote24;

  /// No description provided for @quote25.
  ///
  /// In en, this message translates to:
  /// **'🎪 Life is a circus - make it a spectacular show!'**
  String get quote25;

  /// No description provided for @quote26.
  ///
  /// In en, this message translates to:
  /// **'🎭 Play your role with passion and purpose!'**
  String get quote26;

  /// No description provided for @quote27.
  ///
  /// In en, this message translates to:
  /// **'🎬 Action speaks louder than words. Keep acting!'**
  String get quote27;

  /// No description provided for @quote28.
  ///
  /// In en, this message translates to:
  /// **'🎯 Aim for the stars, land on the moon!'**
  String get quote28;

  /// No description provided for @quote29.
  ///
  /// In en, this message translates to:
  /// **'🏅 Gold medals are forged through daily practice!'**
  String get quote29;

  /// No description provided for @quote30.
  ///
  /// In en, this message translates to:
  /// **'🎸 Rock your habits like a superstar!'**
  String get quote30;

  /// No description provided for @quote31.
  ///
  /// In en, this message translates to:
  /// **'🧠 Your mindset determines your success!'**
  String get quote31;

  /// No description provided for @quote32.
  ///
  /// In en, this message translates to:
  /// **'❤️ Love the process, embrace the journey!'**
  String get quote32;

  /// No description provided for @quote33.
  ///
  /// In en, this message translates to:
  /// **'😊 A positive attitude attracts positive results!'**
  String get quote33;

  /// No description provided for @quote34.
  ///
  /// In en, this message translates to:
  /// **'🌞 Be the sunshine in your own life!'**
  String get quote34;

  /// No description provided for @quote35.
  ///
  /// In en, this message translates to:
  /// **'🦁 Be brave, be bold, be unstoppable!'**
  String get quote35;

  /// No description provided for @quote36.
  ///
  /// In en, this message translates to:
  /// **'🦅 Soar above your limitations!'**
  String get quote36;

  /// No description provided for @quote37.
  ///
  /// In en, this message translates to:
  /// **'🐺 Embrace the wolf within - hungry and focused!'**
  String get quote37;

  /// No description provided for @quote38.
  ///
  /// In en, this message translates to:
  /// **'🦊 Be smart, be strategic, be successful!'**
  String get quote38;

  /// No description provided for @quote39.
  ///
  /// In en, this message translates to:
  /// **'🐝 Busy bees build beautiful things!'**
  String get quote39;

  /// No description provided for @quote40.
  ///
  /// In en, this message translates to:
  /// **'🦉 Wisdom comes from consistent action!'**
  String get quote40;

  /// No description provided for @quote41.
  ///
  /// In en, this message translates to:
  /// **'🏰 Build your empire one brick at a time!'**
  String get quote41;

  /// No description provided for @quote42.
  ///
  /// In en, this message translates to:
  /// **'💰 Invest in yourself - it pays the best interest!'**
  String get quote42;

  /// No description provided for @quote43.
  ///
  /// In en, this message translates to:
  /// **'📈 Your growth chart is going up!'**
  String get quote43;

  /// No description provided for @quote44.
  ///
  /// In en, this message translates to:
  /// **'🎓 Every habit is a lesson in discipline!'**
  String get quote44;

  /// No description provided for @quote45.
  ///
  /// In en, this message translates to:
  /// **'📚 Knowledge + Action = Transformation!'**
  String get quote45;

  /// No description provided for @quote46.
  ///
  /// In en, this message translates to:
  /// **'🔧 You\'re engineering your best self!'**
  String get quote46;

  /// No description provided for @quote47.
  ///
  /// In en, this message translates to:
  /// **'⏰ Time invested in habits is never wasted!'**
  String get quote47;

  /// No description provided for @quote48.
  ///
  /// In en, this message translates to:
  /// **'🎁 Each day is a gift - unwrap it with purpose!'**
  String get quote48;

  /// No description provided for @quote49.
  ///
  /// In en, this message translates to:
  /// **'🌍 You\'re making the world better, starting with you!'**
  String get quote49;

  /// No description provided for @quote50.
  ///
  /// In en, this message translates to:
  /// **'✨ Shine bright, you magnificent human!'**
  String get quote50;

  /// No description provided for @habitReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'🔔 Habit Reminder'**
  String get habitReminderTitle;

  /// No description provided for @habitReminderBody.
  ///
  /// In en, this message translates to:
  /// **'{emoji} Time for \"{title}\"! {quote}'**
  String habitReminderBody(String emoji, String title, String quote);

  /// No description provided for @habitReminders.
  ///
  /// In en, this message translates to:
  /// **'Habit Reminders'**
  String get habitReminders;

  /// No description provided for @habitRemindersDesc.
  ///
  /// In en, this message translates to:
  /// **'Get reminded every 4 hours'**
  String get habitRemindersDesc;

  /// No description provided for @habitRemindersEnabled.
  ///
  /// In en, this message translates to:
  /// **'Habit reminders enabled'**
  String get habitRemindersEnabled;

  /// No description provided for @habitRemindersDisabled.
  ///
  /// In en, this message translates to:
  /// **'Habit reminders disabled'**
  String get habitRemindersDisabled;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategories;

  /// No description provided for @work.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shopping;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get addCategory;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get editCategory;

  /// No description provided for @deleteCategory.
  ///
  /// In en, this message translates to:
  /// **'Delete Category'**
  String get deleteCategory;

  /// No description provided for @deleteCategoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"? Tasks in this category will become uncategorized.'**
  String deleteCategoryConfirm(String name);

  /// No description provided for @categoryName.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get categoryName;

  /// No description provided for @categoryColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get categoryColor;

  /// No description provided for @categoryIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get categoryIcon;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get selectCategory;

  /// No description provided for @noCategory.
  ///
  /// In en, this message translates to:
  /// **'No Category'**
  String get noCategory;

  /// No description provided for @manageCategories.
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get manageCategories;

  /// No description provided for @categoryCreated.
  ///
  /// In en, this message translates to:
  /// **'Category created'**
  String get categoryCreated;

  /// No description provided for @categoryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Category updated'**
  String get categoryUpdated;

  /// No description provided for @categoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get categoryDeleted;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @priorityUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get priorityUrgent;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// No description provided for @priorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @atTimeOfEvent.
  ///
  /// In en, this message translates to:
  /// **'At time of event'**
  String get atTimeOfEvent;

  /// No description provided for @noReminder.
  ///
  /// In en, this message translates to:
  /// **'No Reminder'**
  String get noReminder;

  /// No description provided for @hourBefore.
  ///
  /// In en, this message translates to:
  /// **'hour before'**
  String get hourBefore;

  /// No description provided for @hoursBefore.
  ///
  /// In en, this message translates to:
  /// **'hours before'**
  String get hoursBefore;

  /// No description provided for @hoursAnd.
  ///
  /// In en, this message translates to:
  /// **'hours and'**
  String get hoursAnd;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @customReminder.
  ///
  /// In en, this message translates to:
  /// **'Custom Reminder'**
  String get customReminder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
