// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Todo App';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get about => 'About';

  @override
  String get habits => 'Habits';

  @override
  String get tasks => 'Tasks';

  @override
  String get myDay => 'My Day';

  @override
  String get calendar => 'Calendar';

  @override
  String get noTasksOnDate => 'No tasks on this date';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get currentlyDarkTheme => 'Currently using dark theme';

  @override
  String get currentlyLightTheme => 'Currently using light theme';

  @override
  String get notifications => 'Notifications';

  @override
  String get taskReminders => 'Task Reminders';

  @override
  String get getNotifiedWhenDue => 'Get notified when tasks are due';

  @override
  String get reminderTime => 'Reminder Time';

  @override
  String get minutesBefore => 'minutes before';

  @override
  String get minutesBeforeTask => '15 minutes before task';

  @override
  String get testNotification => 'Test Notification';

  @override
  String get tapToTest => 'Tap to test if notifications work';

  @override
  String get notificationsEnabled => 'Notifications enabled';

  @override
  String get notificationsDisabled => 'Notifications disabled';

  @override
  String get permissionDenied => 'Permission denied';

  @override
  String get testNotificationSent => 'Test notification sent!';

  @override
  String get comingSoon => 'Coming soon!';

  @override
  String get cannotSelectPastTime => 'Cannot select a time in the past';

  @override
  String get appVersion => 'App Version';

  @override
  String get developer => 'Developer';

  @override
  String get developerName => 'Khaled';

  @override
  String get yourStatistics => 'Your Statistics';

  @override
  String get totalTasks => 'Total Tasks';

  @override
  String get completed => 'Completed';

  @override
  String get pending => 'Pending';

  @override
  String get completionRate => 'Completion Rate';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get editName => 'Edit Name';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get editHobby => 'Edit Hobby/Job';

  @override
  String get enterYourHobby => 'Enter your hobby or job';

  @override
  String get addHobby => 'Add your hobby or job';

  @override
  String get openSettings => 'Please open settings to grant access to photos';

  @override
  String get addTask => 'Add Task';

  @override
  String get updateTask => 'Update Task';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get enterTitle => 'Enter your task title';

  @override
  String get enterDescription => 'Enter your task description';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get myTasks => 'My Tasks';

  @override
  String tasksCounter(int done, int total) {
    return '$done of $total tasks';
  }

  @override
  String get noTasksYet => 'No tasks yet';

  @override
  String get startAddingTasks => 'Start adding your tasks!';

  @override
  String get addYourFirstTask => 'Add Your First Task';

  @override
  String get tasksForToday => 'tasks for today';

  @override
  String get allTasksCompleted => 'All tasks completed! 🎉';

  @override
  String get noTasksForToday => 'No tasks for today';

  @override
  String get recurrence => 'Recurrence';

  @override
  String get none => 'None';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get reminder => 'Reminder';

  @override
  String get notify15MinBefore => 'Notify 15 min before';

  @override
  String get noReminderSet => 'No reminder set';

  @override
  String get enableReminders => 'Enable Reminders';

  @override
  String get enableRemindersDesc =>
      'To send you reminders 15 minutes before your tasks, we need permission to show notifications.\n\nWould you like to enable this?';

  @override
  String get enable => 'Enable';

  @override
  String get notNow => 'Not Now';

  @override
  String get permissionRequired => 'Permission Required';

  @override
  String get notificationsDisabledDesc =>
      'Notifications are disabled. To enable reminders:\n\n1. Open your phone Settings\n2. Go to Apps → Todo App\n3. Enable Notifications';

  @override
  String get ok => 'OK';

  @override
  String get subtasks => 'Subtasks';

  @override
  String get addSubtask => 'Add subtask...';

  @override
  String get noSubtasks => 'No subtasks';

  @override
  String get newHabit => 'New Habit';

  @override
  String get habitName => 'Habit name';

  @override
  String get habitNameHint => 'e.g., Drink water';

  @override
  String get chooseEmoji => 'Choose an emoji:';

  @override
  String get goalDaysOptional => 'Goal (days) - optional';

  @override
  String get goalDaysHint => 'e.g., 30, 60, 90';

  @override
  String get noHabitsYet => 'No habits yet';

  @override
  String get startBuildingHabits => 'Start building good habits today!';

  @override
  String get addYourFirstHabit => 'Add Your First Habit';

  @override
  String get today => 'Today';

  @override
  String get bestStreak => 'Best Streak';

  @override
  String get currentStreak => 'Current Streak';

  @override
  String get thisWeek => 'This Week';

  @override
  String get thisMonth => 'This Month';

  @override
  String daysRemaining(int days) {
    return '$days days remaining. Keep going! 💪';
  }

  @override
  String dayStreak(int days) {
    return '$days day streak';
  }

  @override
  String percentThisWeek(int percent) {
    return '$percent% this week';
  }

  @override
  String get goalProgress => 'Goal Progress';

  @override
  String get achieved => '🎉 Achieved!';

  @override
  String get totalDays => 'Total Days';

  @override
  String get daysTracking => 'Days Tracking';

  @override
  String get overallRate => 'Overall Rate';

  @override
  String get markAsDone => 'Mark as Done';

  @override
  String get completedToday => 'Completed Today!';

  @override
  String get editHabit => 'Edit Habit';

  @override
  String get deleteHabit => 'Delete Habit';

  @override
  String deleteHabitConfirm(String title) {
    return 'Are you sure you want to delete \"$title\"? This action cannot be undone.';
  }

  @override
  String started(String date) {
    return 'Started $date';
  }

  @override
  String get notificationTitle => '⏰ Coming Up Soon!';

  @override
  String notificationBody(String title) {
    return '📝 \"$title\" starts in 15 minutes. Get ready! 💪';
  }

  @override
  String get notificationTitleSoon => '⚡ Task Starting Soon!';

  @override
  String notificationBodySoon(String title, int minutes) {
    return '📝 \"$title\" starts in $minutes minutes. Hurry! 🏃';
  }

  @override
  String get testNotificationTitle => '🎉 Notifications Working!';

  @override
  String get testNotificationBody =>
      '✅ Great! You will receive reminders 15 min before your tasks. Stay productive! 🚀';

  @override
  String get deleteAllTasks => 'Delete All Tasks';

  @override
  String get search => 'Search...';

  @override
  String get fillAllFields => 'Please fill all fields';

  @override
  String get flutterDeveloper => 'Flutter Developer';

  @override
  String get quote1 =>
      '💪 You\'re building something great, one day at a time!';

  @override
  String get quote2 => '🔥 Every day you show up, you become stronger!';

  @override
  String get quote3 => '🌟 Small steps lead to big changes. Keep going!';

  @override
  String get quote4 => '🚀 Your future self will thank you for this!';

  @override
  String get quote5 => '💎 Consistency is the key to success!';

  @override
  String get quote6 => '🎯 Stay focused, stay committed, stay unstoppable!';

  @override
  String get quote7 => '⭐ You\'re doing amazing! Don\'t stop now!';

  @override
  String get quote8 =>
      '🌈 Progress, not perfection. You\'re on the right track!';

  @override
  String get quote9 =>
      '💥 Champions are made by the battles they win every day!';

  @override
  String get quote10 => '🏆 Winners never quit, and you\'re a winner!';

  @override
  String get quote11 => '🌱 Growth takes time. Trust the process!';

  @override
  String get quote12 => '⚡ Your determination is your superpower!';

  @override
  String get quote13 => '🎖️ Discipline today, success tomorrow!';

  @override
  String get quote14 => '🌻 Bloom where you are planted. You\'re growing!';

  @override
  String get quote15 => '🔑 The secret to success? Never give up!';

  @override
  String get quote16 =>
      '🧗 Every mountain top is within reach if you keep climbing!';

  @override
  String get quote17 => '🌊 Be like water - persistent and unstoppable!';

  @override
  String get quote18 => '🦋 Transformation happens one day at a time!';

  @override
  String get quote19 => '🌅 Every sunrise is a new chance to succeed!';

  @override
  String get quote20 => '🎨 You are the artist of your own life!';

  @override
  String get quote21 => '⚡ You have the power to change your life!';

  @override
  String get quote22 => '🔥 Ignite your passion and watch yourself soar!';

  @override
  String get quote23 =>
      '💫 Believe in yourself - you\'re capable of amazing things!';

  @override
  String get quote24 => '🌠 Dream big, work hard, stay humble!';

  @override
  String get quote25 => '🎪 Life is a circus - make it a spectacular show!';

  @override
  String get quote26 => '🎭 Play your role with passion and purpose!';

  @override
  String get quote27 => '🎬 Action speaks louder than words. Keep acting!';

  @override
  String get quote28 => '🎯 Aim for the stars, land on the moon!';

  @override
  String get quote29 => '🏅 Gold medals are forged through daily practice!';

  @override
  String get quote30 => '🎸 Rock your habits like a superstar!';

  @override
  String get quote31 => '🧠 Your mindset determines your success!';

  @override
  String get quote32 => '❤️ Love the process, embrace the journey!';

  @override
  String get quote33 => '😊 A positive attitude attracts positive results!';

  @override
  String get quote34 => '🌞 Be the sunshine in your own life!';

  @override
  String get quote35 => '🦁 Be brave, be bold, be unstoppable!';

  @override
  String get quote36 => '🦅 Soar above your limitations!';

  @override
  String get quote37 => '🐺 Embrace the wolf within - hungry and focused!';

  @override
  String get quote38 => '🦊 Be smart, be strategic, be successful!';

  @override
  String get quote39 => '🐝 Busy bees build beautiful things!';

  @override
  String get quote40 => '🦉 Wisdom comes from consistent action!';

  @override
  String get quote41 => '🏰 Build your empire one brick at a time!';

  @override
  String get quote42 => '💰 Invest in yourself - it pays the best interest!';

  @override
  String get quote43 => '📈 Your growth chart is going up!';

  @override
  String get quote44 => '🎓 Every habit is a lesson in discipline!';

  @override
  String get quote45 => '📚 Knowledge + Action = Transformation!';

  @override
  String get quote46 => '🔧 You\'re engineering your best self!';

  @override
  String get quote47 => '⏰ Time invested in habits is never wasted!';

  @override
  String get quote48 => '🎁 Each day is a gift - unwrap it with purpose!';

  @override
  String get quote49 =>
      '🌍 You\'re making the world better, starting with you!';

  @override
  String get quote50 => '✨ Shine bright, you magnificent human!';

  @override
  String get habitReminderTitle => '🔔 Habit Reminder';

  @override
  String habitReminderBody(String emoji, String title, String quote) {
    return '$emoji Time for \"$title\"! $quote';
  }

  @override
  String get habitReminders => 'Habit Reminders';

  @override
  String get habitRemindersDesc => 'Get reminded every 4 hours';

  @override
  String get habitRemindersEnabled => 'Habit reminders enabled';

  @override
  String get habitRemindersDisabled => 'Habit reminders disabled';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get categories => 'Categories';

  @override
  String get category => 'Category';

  @override
  String get allCategories => 'All';

  @override
  String get work => 'Work';

  @override
  String get personal => 'Personal';

  @override
  String get shopping => 'Shopping';

  @override
  String get health => 'Health';

  @override
  String get education => 'Education';

  @override
  String get addCategory => 'Add Category';

  @override
  String get editCategory => 'Edit Category';

  @override
  String get deleteCategory => 'Delete Category';

  @override
  String deleteCategoryConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"? Tasks in this category will become uncategorized.';
  }

  @override
  String get categoryName => 'Category Name';

  @override
  String get categoryColor => 'Color';

  @override
  String get categoryIcon => 'Icon';

  @override
  String get selectCategory => 'Select a category';

  @override
  String get noCategory => 'No Category';

  @override
  String get manageCategories => 'Manage Categories';

  @override
  String get categoryCreated => 'Category created';

  @override
  String get categoryUpdated => 'Category updated';

  @override
  String get categoryDeleted => 'Category deleted';

  @override
  String get priority => 'Priority';

  @override
  String get priorityUrgent => 'Urgent';

  @override
  String get priorityHigh => 'High';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityLow => 'Low';

  @override
  String get atTimeOfEvent => 'At time of event';

  @override
  String get noReminder => 'No Reminder';

  @override
  String get hourBefore => 'hour before';

  @override
  String get hoursBefore => 'hours before';

  @override
  String get hoursAnd => 'hours and';

  @override
  String get custom => 'Custom';

  @override
  String get customReminder => 'Custom Reminder';
}
