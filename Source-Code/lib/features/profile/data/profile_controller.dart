import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../auth/data/auth_controller.dart';

const _kNameKey = 'profile_full_name';
const _kPhoneKey = 'profile_phone';
const _kDobKey = 'profile_dob';
const _kConstituencyKey = 'profile_constituency';
const _kAddressKey = 'profile_address';
const _kAvatarColorKey = 'profile_avatar_color_index';
const _kAvatarIconKey = 'profile_avatar_icon_index';
const _kRemindersKey = 'profile_pref_reminders';
const _kUpdatesKey = 'profile_pref_updates';
const _kLanguageKey = 'profile_pref_language';

const List<Color> kAvatarColors = [
  Color(0xFF1565C0), // Royal Blue
  Color(0xFF0288D1), // Cyan Blue
  Color(0xFF0D47A1), // Navy Blue
  Color(0xFF00838F), // Deep Teal
  Color(0xFF283593), // Indigo
];

const List<IconData> kAvatarIcons = [
  Icons.person_rounded,
  Icons.how_to_vote_rounded,
  Icons.verified_user_rounded,
  Icons.school_rounded,
  Icons.public_rounded,
];

class ProfileState {
  const ProfileState({
    this.fullName = '',
    this.phone = '',
    this.dateOfBirth = '',
    this.constituency = '',
    this.address = '',
    this.avatarColorIndex = 0,
    this.avatarIconIndex = 0,
    this.pollingReminders = true,
    this.electionUpdatesAlerts = true,
    this.language = 'English',
  });

  final String fullName;
  final String phone;
  final String dateOfBirth;
  final String constituency;
  final String address;
  final int avatarColorIndex;
  final int avatarIconIndex;
  final bool pollingReminders;
  final bool electionUpdatesAlerts;
  final String language;

  Color get avatarColor =>
      kAvatarColors[avatarColorIndex.clamp(0, kAvatarColors.length - 1)];

  IconData get avatarIcon =>
      kAvatarIcons[avatarIconIndex.clamp(0, kAvatarIcons.length - 1)];

  ProfileState copyWith({
    String? fullName,
    String? phone,
    String? dateOfBirth,
    String? constituency,
    String? address,
    int? avatarColorIndex,
    int? avatarIconIndex,
    bool? pollingReminders,
    bool? electionUpdatesAlerts,
    String? language,
  }) {
    return ProfileState(
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      constituency: constituency ?? this.constituency,
      address: address ?? this.address,
      avatarColorIndex: avatarColorIndex ?? this.avatarColorIndex,
      avatarIconIndex: avatarIconIndex ?? this.avatarIconIndex,
      pollingReminders: pollingReminders ?? this.pollingReminders,
      electionUpdatesAlerts:
          electionUpdatesAlerts ?? this.electionUpdatesAlerts,
      language: language ?? this.language,
    );
  }
}

final profileControllerProvider =
    NotifierProvider<ProfileController, ProfileState>(
  ProfileController.new,
);

class ProfileController extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final authUser = ref.watch(authControllerProvider).user;

    return ProfileState(
      fullName: prefs.getString(_kNameKey) ?? authUser?.fullName ?? '',
      phone: prefs.getString(_kPhoneKey) ?? '',
      dateOfBirth: prefs.getString(_kDobKey) ?? '',
      constituency: prefs.getString(_kConstituencyKey) ?? '',
      address: prefs.getString(_kAddressKey) ?? '',
      avatarColorIndex: prefs.getInt(_kAvatarColorKey) ?? 0,
      avatarIconIndex: prefs.getInt(_kAvatarIconKey) ?? 0,
      pollingReminders: prefs.getBool(_kRemindersKey) ?? true,
      electionUpdatesAlerts: prefs.getBool(_kUpdatesKey) ?? true,
      language: prefs.getString(_kLanguageKey) ?? 'English',
    );
  }

  Future<void> savePersonalInfo({
    required String fullName,
    required String phone,
    required String dateOfBirth,
    required String constituency,
    required String address,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_kNameKey, fullName.trim());
    await prefs.setString(_kPhoneKey, phone.trim());
    await prefs.setString(_kDobKey, dateOfBirth.trim());
    await prefs.setString(_kConstituencyKey, constituency.trim());
    await prefs.setString(_kAddressKey, address.trim());

    state = state.copyWith(
      fullName: fullName.trim(),
      phone: phone.trim(),
      dateOfBirth: dateOfBirth.trim(),
      constituency: constituency.trim(),
      address: address.trim(),
    );
  }

  Future<void> setAvatar({int? colorIndex, int? iconIndex}) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final nextColor = colorIndex ?? state.avatarColorIndex;
    final nextIcon = iconIndex ?? state.avatarIconIndex;
    await prefs.setInt(_kAvatarColorKey, nextColor);
    await prefs.setInt(_kAvatarIconKey, nextIcon);

    state = state.copyWith(
      avatarColorIndex: nextColor,
      avatarIconIndex: nextIcon,
    );
  }

  Future<void> updatePreferences({
    bool? pollingReminders,
    bool? electionUpdatesAlerts,
    String? language,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final nextReminders = pollingReminders ?? state.pollingReminders;
    final nextUpdates = electionUpdatesAlerts ?? state.electionUpdatesAlerts;
    final nextLang = language ?? state.language;

    await prefs.setBool(_kRemindersKey, nextReminders);
    await prefs.setBool(_kUpdatesKey, nextUpdates);
    await prefs.setString(_kLanguageKey, nextLang);

    state = state.copyWith(
      pollingReminders: nextReminders,
      electionUpdatesAlerts: nextUpdates,
      language: nextLang,
    );
  }
}
