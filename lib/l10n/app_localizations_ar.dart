// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'تطبيق المهام';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get about => 'حول';

  @override
  String get habits => 'العادات';

  @override
  String get tasks => 'المهام';

  @override
  String get myDay => 'يومي';

  @override
  String get calendar => 'التقويم';

  @override
  String get noTasksOnDate => 'لا توجد مهام في هذا التاريخ';

  @override
  String get appearance => 'المظهر';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get currentlyDarkTheme => 'يستخدم حالياً المظهر الداكن';

  @override
  String get currentlyLightTheme => 'يستخدم حالياً المظهر الفاتح';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get taskReminders => 'تذكيرات المهام';

  @override
  String get getNotifiedWhenDue => 'احصل على إشعار عند موعد المهمة';

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String get minutesBefore => 'دقيقة قبل';

  @override
  String get minutesBeforeTask => 'قبل 15 دقيقة من المهمة';

  @override
  String get testNotification => 'اختبار الإشعارات';

  @override
  String get tapToTest => 'اضغط لاختبار عمل الإشعارات';

  @override
  String get notificationsEnabled => 'تم تفعيل الإشعارات';

  @override
  String get notificationsDisabled => 'تم تعطيل الإشعارات';

  @override
  String get permissionDenied => 'تم رفض الإذن';

  @override
  String get testNotificationSent => 'تم إرسال إشعار تجريبي!';

  @override
  String get comingSoon => 'قريباً!';

  @override
  String get cannotSelectPastTime => 'لا يمكن اختيار وقت في الماضي';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get developer => 'المطور';

  @override
  String get developerName => 'خالد';

  @override
  String get yourStatistics => 'إحصائياتك';

  @override
  String get totalTasks => 'إجمالي المهام';

  @override
  String get completed => 'مكتملة';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get completionRate => 'نسبة الإنجاز';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get chooseFromGallery => 'اختيار من المعرض';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get editName => 'تعديل الاسم';

  @override
  String get enterYourName => 'أدخل اسمك';

  @override
  String get editHobby => 'تعديل الهواية/الوظيفة';

  @override
  String get enterYourHobby => 'أدخل هوايتك أو وظيفتك';

  @override
  String get addHobby => 'أضف هوايتك أو وظيفتك';

  @override
  String get openSettings => 'يجب فتح الإعدادات لمنح الإذن للوصول إلى الصور';

  @override
  String get addTask => 'إضافة مهمة';

  @override
  String get updateTask => 'تحديث المهمة';

  @override
  String get title => 'العنوان';

  @override
  String get description => 'الوصف';

  @override
  String get enterTitle => 'أدخل عنوان المهمة';

  @override
  String get enterDescription => 'أدخل وصف المهمة';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get add => 'إضافة';

  @override
  String get edit => 'تعديل';

  @override
  String get myTasks => 'مهامي';

  @override
  String tasksCounter(int done, int total) {
    return '$done من $total مهمة';
  }

  @override
  String get noTasksYet => 'لا توجد مهام بعد';

  @override
  String get startAddingTasks => 'ابدأ بإضافة مهامك!';

  @override
  String get addYourFirstTask => 'أضف مهمتك الأولى';

  @override
  String get tasksForToday => 'مهام لليوم';

  @override
  String get allTasksCompleted => 'تم إنجاز جميع المهام! 🎉';

  @override
  String get noTasksForToday => 'لا توجد مهام لليوم';

  @override
  String get recurrence => 'التكرار';

  @override
  String get none => 'بدون';

  @override
  String get daily => 'يومي';

  @override
  String get weekly => 'أسبوعي';

  @override
  String get monthly => 'شهري';

  @override
  String get reminder => 'التذكير';

  @override
  String get notify15MinBefore => 'إشعار قبل 15 دقيقة';

  @override
  String get noReminderSet => 'لا يوجد تذكير';

  @override
  String get enableReminders => 'تفعيل التذكيرات';

  @override
  String get enableRemindersDesc =>
      'لإرسال تذكيرات قبل 15 دقيقة من مهامك، نحتاج إذناً لإظهار الإشعارات.\n\nهل تريد تفعيل هذا؟';

  @override
  String get enable => 'تفعيل';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get permissionRequired => 'مطلوب إذن';

  @override
  String get notificationsDisabledDesc =>
      'الإشعارات معطلة. لتفعيل التذكيرات:\n\n1. افتح إعدادات الهاتف\n2. اذهب إلى التطبيقات ← تطبيق المهام\n3. فعّل الإشعارات';

  @override
  String get ok => 'حسناً';

  @override
  String get subtasks => 'المهام الفرعية';

  @override
  String get addSubtask => 'أضف مهمة فرعية...';

  @override
  String get noSubtasks => 'لا توجد مهام فرعية';

  @override
  String get newHabit => 'عادة جديدة';

  @override
  String get habitName => 'اسم العادة';

  @override
  String get habitNameHint => 'مثال: شرب الماء';

  @override
  String get chooseEmoji => 'اختر رمزاً:';

  @override
  String get goalDaysOptional => 'الهدف (أيام) - اختياري';

  @override
  String get goalDaysHint => 'مثال: 30، 60، 90';

  @override
  String get noHabitsYet => 'لا توجد عادات بعد';

  @override
  String get startBuildingHabits => 'ابدأ ببناء عادات جيدة اليوم!';

  @override
  String get addYourFirstHabit => 'أضف عادتك الأولى';

  @override
  String get today => 'اليوم';

  @override
  String get bestStreak => 'أفضل سلسلة';

  @override
  String get currentStreak => 'السلسلة الحالية';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String daysRemaining(int days) {
    return 'باقي $days يوم. استمر! 💪';
  }

  @override
  String dayStreak(int days) {
    return 'سلسلة $days يوم';
  }

  @override
  String percentThisWeek(int percent) {
    return '$percent٪ هذا الأسبوع';
  }

  @override
  String get goalProgress => 'تقدم الهدف';

  @override
  String get achieved => '🎉 تم تحقيقه!';

  @override
  String get totalDays => 'إجمالي الأيام';

  @override
  String get daysTracking => 'أيام التتبع';

  @override
  String get overallRate => 'النسبة الكلية';

  @override
  String get markAsDone => 'تحديد كمنجز';

  @override
  String get completedToday => 'مكتمل اليوم!';

  @override
  String get editHabit => 'تعديل العادة';

  @override
  String get deleteHabit => 'حذف العادة';

  @override
  String deleteHabitConfirm(String title) {
    return 'هل أنت متأكد من حذف \"$title\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String started(String date) {
    return 'بدأ في $date';
  }

  @override
  String get notificationTitle => '⏰ قادم قريباً!';

  @override
  String notificationBody(String title) {
    return '📝 \"$title\" يبدأ خلال 15 دقيقة. استعد! 💪';
  }

  @override
  String get notificationTitleSoon => '⚡ المهمة تبدأ قريباً!';

  @override
  String notificationBodySoon(String title, int minutes) {
    return '📝 \"$title\" يبدأ خلال $minutes دقيقة. أسرع! 🏃';
  }

  @override
  String get testNotificationTitle => '🎉 الإشعارات تعمل!';

  @override
  String get testNotificationBody =>
      '✅ رائع! ستتلقى تذكيرات قبل 15 دقيقة من مهامك. ابقَ منتجاً! 🚀';

  @override
  String get deleteAllTasks => 'حذف جميع المهام';

  @override
  String get search => 'بحث...';

  @override
  String get fillAllFields => 'يرجى ملء جميع الحقول';

  @override
  String get flutterDeveloper => 'مطور فلاتر';

  @override
  String get quote1 => '💪 أنت تبني شيئاً عظيماً، يوماً بيوم!';

  @override
  String get quote2 => '🔥 كل يوم تظهر فيه، تصبح أقوى!';

  @override
  String get quote3 => '🌟 الخطوات الصغيرة تؤدي إلى تغييرات كبيرة. استمر!';

  @override
  String get quote4 => '🚀 نسختك المستقبلية ستشكرك على هذا!';

  @override
  String get quote5 => '💎 الاستمرارية هي مفتاح النجاح!';

  @override
  String get quote6 => '🎯 ابقَ مركزاً، ملتزماً، لا يُوقف!';

  @override
  String get quote7 => '⭐ أنت رائع! لا تتوقف الآن!';

  @override
  String get quote8 => '🌈 التقدم، وليس الكمال. أنت على الطريق الصحيح!';

  @override
  String get quote9 => '💥 الأبطال يُصنعون من المعارك التي يخوضونها كل يوم!';

  @override
  String get quote10 => '🏆 الفائزون لا يستسلمون، وأنت فائز!';

  @override
  String get quote11 => '🌱 النمو يحتاج وقتاً. ثق بالعملية!';

  @override
  String get quote12 => '⚡ عزيمتك هي قوتك الخارقة!';

  @override
  String get quote13 => '🎖️ الانضباط اليوم، النجاح غداً!';

  @override
  String get quote14 => '🌻 ازدهر حيث زُرعت. أنت تنمو!';

  @override
  String get quote15 => '🔑 سر النجاح؟ لا تستسلم أبداً!';

  @override
  String get quote16 => '🧗 كل قمة جبل في متناولك إذا استمررت بالتسلق!';

  @override
  String get quote17 => '🌊 كن كالماء - مثابراً ولا يُوقف!';

  @override
  String get quote18 => '🦋 التحول يحدث يوماً بيوم!';

  @override
  String get quote19 => '🌅 كل شروق شمس هو فرصة جديدة للنجاح!';

  @override
  String get quote20 => '🎨 أنت فنان حياتك الخاصة!';

  @override
  String get quote21 => '⚡ لديك القوة لتغيير حياتك!';

  @override
  String get quote22 => '🔥 أشعل شغفك وشاهد نفسك تحلق!';

  @override
  String get quote23 => '💫 آمن بنفسك - أنت قادر على أشياء مذهلة!';

  @override
  String get quote24 => '🌠 احلم كبيراً، اعمل بجد، ابقَ متواضعاً!';

  @override
  String get quote25 => '🎪 الحياة سيرك - اجعلها عرضاً مذهلاً!';

  @override
  String get quote26 => '🎭 العب دورك بشغف وهدف!';

  @override
  String get quote27 => '🎬 الأفعال أبلغ من الكلمات. استمر بالعمل!';

  @override
  String get quote28 => '🎯 صوِّب نحو النجوم، وحطَّ على القمر!';

  @override
  String get quote29 => '🏅 الميداليات الذهبية تُصنع بالتدريب اليومي!';

  @override
  String get quote30 => '🎸 اعزف عاداتك كنجم روك!';

  @override
  String get quote31 => '🧠 عقليتك تحدد نجاحك!';

  @override
  String get quote32 => '❤️ أحب العملية، واحتضن الرحلة!';

  @override
  String get quote33 => '😊 الموقف الإيجابي يجذب نتائج إيجابية!';

  @override
  String get quote34 => '🌞 كن الشمس في حياتك الخاصة!';

  @override
  String get quote35 => '🦁 كن شجاعاً، جريئاً، لا يُوقف!';

  @override
  String get quote36 => '🦅 حلِّق فوق قيودك!';

  @override
  String get quote37 => '🐺 احتضن الذئب بداخلك - جائع ومركز!';

  @override
  String get quote38 => '🦊 كن ذكياً، استراتيجياً، ناجحاً!';

  @override
  String get quote39 => '🐝 النحل المشغول يبني أشياء جميلة!';

  @override
  String get quote40 => '🦉 الحكمة تأتي من العمل المستمر!';

  @override
  String get quote41 => '🏰 ابنِ إمبراطوريتك لبنة لبنة!';

  @override
  String get quote42 => '💰 استثمر في نفسك - أفضل عائد!';

  @override
  String get quote43 => '📈 مخطط نموك يتصاعد!';

  @override
  String get quote44 => '🎓 كل عادة درس في الانضباط!';

  @override
  String get quote45 => '📚 المعرفة + العمل = التحول!';

  @override
  String get quote46 => '🔧 أنت تهندس أفضل نسخة منك!';

  @override
  String get quote47 => '⏰ الوقت المستثمر في العادات لا يُهدر أبداً!';

  @override
  String get quote48 => '🎁 كل يوم هدية - افتحها بهدف!';

  @override
  String get quote49 => '🌍 أنت تجعل العالم أفضل، بدءاً بنفسك!';

  @override
  String get quote50 => '✨ تألق بشدة، أيها الإنسان الرائع!';

  @override
  String get habitReminderTitle => '🔔 تذكير بالعادة';

  @override
  String habitReminderBody(String emoji, String title, String quote) {
    return '$emoji حان وقت \"$title\"! $quote';
  }

  @override
  String get habitReminders => 'تذكيرات العادات';

  @override
  String get habitRemindersDesc => 'احصل على تذكيرات كل 4 ساعات';

  @override
  String get habitRemindersEnabled => 'تم تفعيل تذكيرات العادات';

  @override
  String get habitRemindersDisabled => 'تم تعطيل تذكيرات العادات';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get categories => 'التصنيفات';

  @override
  String get category => 'التصنيف';

  @override
  String get allCategories => 'الكل';

  @override
  String get work => 'العمل';

  @override
  String get personal => 'شخصي';

  @override
  String get shopping => 'التسوق';

  @override
  String get health => 'الصحة';

  @override
  String get education => 'التعليم';

  @override
  String get addCategory => 'إضافة تصنيف';

  @override
  String get editCategory => 'تعديل التصنيف';

  @override
  String get deleteCategory => 'حذف التصنيف';

  @override
  String deleteCategoryConfirm(String name) {
    return 'هل أنت متأكد من حذف \"$name\"؟ المهام في هذا التصنيف ستصبح بدون تصنيف.';
  }

  @override
  String get categoryName => 'اسم التصنيف';

  @override
  String get categoryColor => 'اللون';

  @override
  String get categoryIcon => 'الأيقونة';

  @override
  String get selectCategory => 'اختر تصنيفاً';

  @override
  String get noCategory => 'بدون تصنيف';

  @override
  String get manageCategories => 'إدارة التصنيفات';

  @override
  String get categoryCreated => 'تم إنشاء التصنيف';

  @override
  String get categoryUpdated => 'تم تحديث التصنيف';

  @override
  String get categoryDeleted => 'تم حذف التصنيف';

  @override
  String get priority => 'الأولوية';

  @override
  String get priorityUrgent => 'عاجل';

  @override
  String get priorityHigh => 'مرتفع';

  @override
  String get priorityMedium => 'متوسط';

  @override
  String get priorityLow => 'منخفض';

  @override
  String get atTimeOfEvent => 'في وقت الحدث';

  @override
  String get noReminder => 'بدون تذكير';

  @override
  String get hourBefore => 'ساعة قبل';

  @override
  String get hoursBefore => 'ساعات قبل';

  @override
  String get hoursAnd => 'ساعات و';

  @override
  String get custom => 'تخصيص';

  @override
  String get customReminder => 'تذكير مخصص';
}
