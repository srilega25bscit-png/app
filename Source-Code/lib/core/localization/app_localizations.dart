import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_providers.dart';

const String _kAppLanguageKey = 'app_language_code';

enum AppLanguage {
  english('en', 'English', 'EN'),
  tamil('ta', 'தமிழ்', 'த');

  const AppLanguage(this.code, this.label, this.shortLabel);
  final String code;
  final String label;
  final String shortLabel;
}

final languageControllerProvider =
    NotifierProvider<LanguageController, AppLanguage>(
  LanguageController.new,
);

class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final code = prefs.getString(_kAppLanguageKey);
    return code == AppLanguage.tamil.code
        ? AppLanguage.tamil
        : AppLanguage.english;
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_kAppLanguageKey, language.code);
  }

  Future<void> toggleLanguage() async {
    final next = state == AppLanguage.english
        ? AppLanguage.tamil
        : AppLanguage.english;
    await setLanguage(next);
  }
}

final appStringsProvider = Provider<AppStrings>((ref) {
  final lang = ref.watch(languageControllerProvider);
  return lang == AppLanguage.tamil ? AppStrings.tamil : AppStrings.english;
});

class AppStrings {
  const AppStrings({
    required this.appName,
    required this.tagline,
    required this.navHome,
    required this.navServices,
    required this.navUpdates,
    required this.navSettings,
    required this.welcomeDefault,
    required this.helloPrefix,
    required this.heroSubtitle,
    required this.verifiedVoter,
    required this.quickAccess,
    required this.qaRegister,
    required this.qaRegisterSub,
    required this.qaEligibility,
    required this.qaEligibilitySub,
    required this.qaBooth,
    required this.qaBoothSub,
    required this.qaUpdates,
    required this.qaUpdatesSub,
    required this.voterServices,
    required this.exploreAll,
    required this.docChecklistTitle,
    required this.docChecklistSub,
    required this.importantUpdates,
    required this.viewAll,
    required this.myReminders,
    required this.add,
    required this.noReminders,
    required this.noRemindersSub,
    required this.addReminder,
    required this.settingsTitle,
    required this.accountSection,
    required this.languageSection,
    required this.languageSubtitle,
    required this.appearanceSection,
    required this.themeMode,
    required this.themeModeSub,
    required this.themeSystem,
    required this.themeLight,
    required this.themeDark,
    required this.aboutSection,
    required this.replayOnboarding,
    required this.logout,
    required this.searchTooltip,
    required this.profileTooltip,
    required this.notificationsTitle,
    required this.markRead,
    required this.allCaughtUp,
    required this.preferences,
    required this.availableServices,
  });

  final String appName;
  final String tagline;
  final String navHome;
  final String navServices;
  final String navUpdates;
  final String navSettings;
  final String welcomeDefault;
  final String helloPrefix;
  final String heroSubtitle;
  final String verifiedVoter;
  final String quickAccess;
  final String qaRegister;
  final String qaRegisterSub;
  final String qaEligibility;
  final String qaEligibilitySub;
  final String qaBooth;
  final String qaBoothSub;
  final String qaUpdates;
  final String qaUpdatesSub;
  final String voterServices;
  final String exploreAll;
  final String docChecklistTitle;
  final String docChecklistSub;
  final String importantUpdates;
  final String viewAll;
  final String myReminders;
  final String add;
  final String noReminders;
  final String noRemindersSub;
  final String addReminder;
  final String settingsTitle;
  final String accountSection;
  final String languageSection;
  final String languageSubtitle;
  final String appearanceSection;
  final String themeMode;
  final String themeModeSub;
  final String themeSystem;
  final String themeLight;
  final String themeDark;
  final String aboutSection;
  final String replayOnboarding;
  final String logout;
  final String searchTooltip;
  final String profileTooltip;
  final String notificationsTitle;
  final String markRead;
  final String allCaughtUp;
  final String preferences;
  final String availableServices;

  static const AppStrings english = AppStrings(
    appName: 'Electra',
    tagline: 'Your Vote, Your Voice',
    navHome: 'Home',
    navServices: 'Services',
    navUpdates: 'Updates',
    navSettings: 'Settings',
    welcomeDefault: 'Welcome to Electra',
    helloPrefix: 'Hello,',
    heroSubtitle:
        'Access voter services, check eligibility, and stay updated with the latest election announcements.',
    verifiedVoter: 'Verified Voter Account',
    quickAccess: 'Quick Access',
    qaRegister: 'Register',
    qaRegisterSub: 'Enrollment guide',
    qaEligibility: 'Eligibility',
    qaEligibilitySub: 'Check criteria',
    qaBooth: 'Polling Booth',
    qaBoothSub: 'Find station',
    qaUpdates: 'Updates',
    qaUpdatesSub: 'Latest alerts',
    voterServices: 'Voter Services',
    exploreAll: 'Explore All',
    docChecklistTitle: 'Document & Registration Checklist',
    docChecklistSub:
        'Prepare required proofs and verify your constituency status.',
    importantUpdates: 'Important Updates',
    viewAll: 'View All',
    myReminders: 'My Polling Reminders',
    add: 'Add',
    noReminders: 'No reminders saved',
    noRemindersSub: 'Save personal offline reminders for polling day.',
    addReminder: 'Add Reminder',
    settingsTitle: 'Settings',
    accountSection: 'Account',
    languageSection: 'Language',
    languageSubtitle: 'Switch the app instantly between English and தமிழ்.',
    appearanceSection: 'Appearance',
    themeMode: 'Theme Mode',
    themeModeSub:
        'Switch between System, crisp Blue & White Light, and Navy Dark modes.',
    themeSystem: 'System',
    themeLight: 'Light',
    themeDark: 'Dark',
    aboutSection: 'About',
    replayOnboarding: 'Replay Onboarding Tour',
    logout: 'Log Out',
    searchTooltip: 'Search',
    profileTooltip: 'Profile',
    notificationsTitle: 'Notifications',
    markRead: 'Mark Read',
    allCaughtUp: 'All Caught Up!',
    preferences: 'Preferences',
    availableServices: 'Available Services',
  );

  static const AppStrings tamil = AppStrings(
    appName: 'எலக்ட்ரா',
    tagline: 'உங்கள் வாக்கு, உங்கள் குரல்',
    navHome: 'முகப்பு',
    navServices: 'சேவைகள்',
    navUpdates: 'அறிவிப்புகள்',
    navSettings: 'அமைப்புகள்',
    welcomeDefault: 'எலக்ட்ராவுக்கு வரவேற்கிறோம்',
    helloPrefix: 'வணக்கம்,',
    heroSubtitle:
        'வாக்காளர் சேவைகள், தகுதிச் சோதனை மற்றும் சமீபத்திய தேர்தல் அறிவிப்புகளை எளிதாக அணுகவும்.',
    verifiedVoter: 'சரிபார்க்கப்பட்ட வாக்காளர் கணக்கு',
    quickAccess: 'விரைவு அணுகல்',
    qaRegister: 'பதிவு',
    qaRegisterSub: 'பதிவு வழிகாட்டி',
    qaEligibility: 'தகுதி',
    qaEligibilitySub: 'விதிகளை சரிபார்க்க',
    qaBooth: 'வாக்குச் சாவடி',
    qaBoothSub: 'நிலையம் தேடுக',
    qaUpdates: 'அறிவிப்புகள்',
    qaUpdatesSub: 'புதிய தகவல்கள்',
    voterServices: 'வாக்காளர் சேவைகள்',
    exploreAll: 'அனைத்தும்',
    docChecklistTitle: 'ஆவணங்கள் & பதிவு பட்டியல்',
    docChecklistSub:
        'தேவையான சான்றுகளை தயார் செய்து உங்கள் தொகுதி நிலையை சரிபார்க்கவும்.',
    importantUpdates: 'முக்கிய அறிவிப்புகள்',
    viewAll: 'அனைத்தும் காண்க',
    myReminders: 'என் வாக்குப்பதிவு நினைவூட்டல்கள்',
    add: 'சேர்',
    noReminders: 'நினைவூட்டல்கள் இல்லை',
    noRemindersSub:
        'வாக்குப்பதிவு நாளுக்கான தனிப்பட்ட நினைவூட்டல்களை சேமிக்கவும்.',
    addReminder: 'நினைவூட்டல் சேர்',
    settingsTitle: 'அமைப்புகள்',
    accountSection: 'கணக்கு',
    languageSection: 'மொழி',
    languageSubtitle: 'ஆங்கிலம் மற்றும் தமிழ் இடையே உடனடியாக மாற்றவும்.',
    appearanceSection: 'தோற்றம்',
    themeMode: 'தீம் முறை',
    themeModeSub: 'சிஸ்டம், நீலம் & வெள்ளை ஒளி, அல்லது இருண்ட முறை.',
    themeSystem: 'சிஸ்டம்',
    themeLight: 'ஒளி',
    themeDark: 'இருள்',
    aboutSection: 'பற்றி',
    replayOnboarding: 'அறிமுக சுற்று மீண்டும் காண்க',
    logout: 'வெளியேறு',
    searchTooltip: 'தேடு',
    profileTooltip: 'சுயவிவரம்',
    notificationsTitle: 'அறிவிப்புகள்',
    markRead: 'படித்ததாக குறி',
    allCaughtUp: 'அனைத்தும் படித்துவிட்டீர்கள்!',
    preferences: 'விருப்பங்கள்',
    availableServices: 'கிடைக்கும் சேவைகள்',
  );
}
