import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

const String _kReadIdsKey = 'notification_read_ids';
const String _kPrefAnnouncementsKey = 'notif_pref_announcements';
const String _kPrefRemindersKey = 'notif_pref_reminders';
const String _kPrefUpdatesKey = 'notif_pref_updates';
const String _kPrefQuietHoursKey = 'notif_pref_quiet_hours';

enum NotificationCategory {
  announcements('Announcements', Icons.campaign_rounded),
  reminders('Reminders', Icons.alarm_rounded),
  updates('Updates', Icons.event_available_rounded);

  const NotificationCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class ElectionNotification {
  const ElectionNotification({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.dateLabel,
  });

  final String id;
  final String title;
  final String summary;
  final NotificationCategory category;
  final String dateLabel;

  IconData get icon => category.icon;
  String get categoryLabel => category.label;
}

const List<ElectionNotification> kElectionNotifications = [
  ElectionNotification(
    id: 'notif_roll_window',
    title: 'Voter Roll Verification Window Open',
    summary:
        'Review your name, address, and constituency details before the final electoral roll is published.',
    category: NotificationCategory.updates,
    dateLabel: 'Updated Today',
  ),
  ElectionNotification(
    id: 'notif_reg_deadline',
    title: 'Registration Reminder: Submit Form 6 Early',
    summary:
        'First-time voters are encouraged to complete enrollment ahead of the revision cutoff date.',
    category: NotificationCategory.reminders,
    dateLabel: 'Today',
  ),
  ElectionNotification(
    id: 'notif_awareness_drive',
    title: 'First-Time Voter Awareness Drive',
    summary:
        'Community workshops are running this week to help newly eligible citizens complete registration smoothly.',
    category: NotificationCategory.announcements,
    dateLabel: '2 days ago',
  ),
  ElectionNotification(
    id: 'notif_photo_id',
    title: 'Carry Accepted Photo ID on Polling Day',
    summary:
        'Remember to bring your EPIC card or a valid government-issued photo ID when visiting your booth.',
    category: NotificationCategory.reminders,
    dateLabel: '5 days ago',
  ),
  ElectionNotification(
    id: 'notif_accessibility',
    title: 'Accessible Voting Support Announced',
    summary:
        'Priority lanes, ramps, and assistance desks are arranged for senior citizens and voters with disabilities.',
    category: NotificationCategory.announcements,
    dateLabel: '1 week ago',
  ),
];

class NotificationsState {
  const NotificationsState({
    this.readIds = const {},
    this.announcementsEnabled = true,
    this.remindersEnabled = true,
    this.updatesEnabled = true,
    this.quietHoursEnabled = false,
  });

  final Set<String> readIds;
  final bool announcementsEnabled;
  final bool remindersEnabled;
  final bool updatesEnabled;
  final bool quietHoursEnabled;

  List<ElectionNotification> get visibleNotifications {
    return kElectionNotifications.where((n) {
      return switch (n.category) {
        NotificationCategory.announcements => announcementsEnabled,
        NotificationCategory.reminders => remindersEnabled,
        NotificationCategory.updates => updatesEnabled,
      };
    }).toList();
  }

  int get unreadCount =>
      visibleNotifications.where((n) => !readIds.contains(n.id)).length;

  bool isRead(String id) => readIds.contains(id);

  NotificationsState copyWith({
    Set<String>? readIds,
    bool? announcementsEnabled,
    bool? remindersEnabled,
    bool? updatesEnabled,
    bool? quietHoursEnabled,
  }) {
    return NotificationsState(
      readIds: readIds ?? this.readIds,
      announcementsEnabled: announcementsEnabled ?? this.announcementsEnabled,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      updatesEnabled: updatesEnabled ?? this.updatesEnabled,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
    );
  }
}

final notificationsControllerProvider =
    NotifierProvider<NotificationsController, NotificationsState>(
  NotificationsController.new,
);

class NotificationsController extends Notifier<NotificationsState> {
  @override
  NotificationsState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final savedRead = prefs.getStringList(_kReadIdsKey) ?? const [];
    return NotificationsState(
      readIds: savedRead.toSet(),
      announcementsEnabled: prefs.getBool(_kPrefAnnouncementsKey) ?? true,
      remindersEnabled: prefs.getBool(_kPrefRemindersKey) ?? true,
      updatesEnabled: prefs.getBool(_kPrefUpdatesKey) ?? true,
      quietHoursEnabled: prefs.getBool(_kPrefQuietHoursKey) ?? false,
    );
  }

  Future<void> markAsRead(String id) async {
    if (state.readIds.contains(id)) return;
    final next = Set<String>.from(state.readIds)..add(id);
    state = state.copyWith(readIds: next);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setStringList(_kReadIdsKey, next.toList());
  }

  Future<void> markAllAsRead() async {
    final next = kElectionNotifications.map((n) => n.id).toSet();
    state = state.copyWith(readIds: next);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setStringList(_kReadIdsKey, next.toList());
  }

  Future<void> updatePreferences({
    bool? announcementsEnabled,
    bool? remindersEnabled,
    bool? updatesEnabled,
    bool? quietHoursEnabled,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final nextAnnouncements =
        announcementsEnabled ?? state.announcementsEnabled;
    final nextReminders = remindersEnabled ?? state.remindersEnabled;
    final nextUpdates = updatesEnabled ?? state.updatesEnabled;
    final nextQuiet = quietHoursEnabled ?? state.quietHoursEnabled;

    await prefs.setBool(_kPrefAnnouncementsKey, nextAnnouncements);
    await prefs.setBool(_kPrefRemindersKey, nextReminders);
    await prefs.setBool(_kPrefUpdatesKey, nextUpdates);
    await prefs.setBool(_kPrefQuietHoursKey, nextQuiet);

    state = state.copyWith(
      announcementsEnabled: nextAnnouncements,
      remindersEnabled: nextReminders,
      updatesEnabled: nextUpdates,
      quietHoursEnabled: nextQuiet,
    );
  }
}
