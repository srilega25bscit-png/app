import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';

const String _kAdminEmailKey = 'admin_email';
const String _kAdminSaltKey = 'admin_salt';
const String _kAdminHashKey = 'admin_password_hash';
const String _kAdminSessionKey = 'admin_session_active';
const String _kAdminItemsKey = 'admin_content_items_json';

enum AdminContentType {
  faq('FAQs', 'FAQ', Icons.help_outline_rounded),
  article('Articles', 'Article', Icons.menu_book_rounded),
  announcement('Announcements', 'Announcement', Icons.campaign_rounded),
  voterInfo('Voter Info', 'Voter Info', Icons.badge_rounded);

  const AdminContentType(this.label, this.singular, this.icon);
  final String label;
  final String singular;
  final IconData icon;
}

class AdminContentItem {
  const AdminContentItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.category,
    required this.updatedAt,
  });

  final String id;
  final AdminContentType type;
  final String title;
  final String body;
  final String category;
  final String updatedAt;

  AdminContentItem copyWith({
    String? title,
    String? body,
    String? category,
    String? updatedAt,
  }) {
    return AdminContentItem(
      id: id,
      type: type,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'body': body,
        'category': category,
        'updatedAt': updatedAt,
      };

  factory AdminContentItem.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? 'faq';
    final parsedType = AdminContentType.values.firstWhere(
      (t) => t.name == typeName,
      orElse: () => AdminContentType.faq,
    );
    return AdminContentItem(
      id: json['id'] as String? ?? '',
      type: parsedType,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      updatedAt: json['updatedAt'] as String? ?? '',
    );
  }
}

const List<AdminContentItem> _kDefaultAdminItems = [
  AdminContentItem(
    id: 'adm_faq_1',
    type: AdminContentType.faq,
    title: 'How do I check my name in the voter list?',
    body:
        'Visit electoralsearch.eci.gov.in and search using your EPIC number or personal details.',
    category: 'Registration',
    updatedAt: '2026-12-29',
  ),
  AdminContentItem(
    id: 'adm_art_1',
    type: AdminContentType.article,
    title: 'Why Youth Participation Strengthens Democracy',
    body:
        'First-time voters bring fresh priorities to civic governance and help shape long-term community policies.',
    category: 'Awareness',
    updatedAt: '2026-12-29',
  ),
  AdminContentItem(
    id: 'adm_ann_1',
    type: AdminContentType.announcement,
    title: 'Special Voter Enrollment Camp This Weekend',
    body:
        'Local ward offices will remain open from 9:00 AM to 5:00 PM to assist citizens with Form 6 and Form 8.',
    category: 'Deadlines',
    updatedAt: '2026-12-29',
  ),
  AdminContentItem(
    id: 'adm_info_1',
    type: AdminContentType.voterInfo,
    title: 'Accepted Alternative Photo IDs on Polling Day',
    body:
        'If you do not have your physical EPIC card, bring a valid Passport, Driving License, PAN, or Aadhaar card.',
    category: 'Guidelines',
    updatedAt: '2026-12-29',
  ),
];

class AdminState {
  const AdminState({
    this.isConfigured = false,
    this.isAuthenticated = false,
    this.adminEmail,
    this.items = const [],
    this.errorMessage,
  });

  final bool isConfigured;
  final bool isAuthenticated;
  final String? adminEmail;
  final List<AdminContentItem> items;
  final String? errorMessage;

  List<AdminContentItem> itemsFor(AdminContentType type) =>
      items.where((i) => i.type == type).toList();

  AdminState copyWith({
    bool? isConfigured,
    bool? isAuthenticated,
    String? adminEmail,
    List<AdminContentItem>? items,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AdminState(
      isConfigured: isConfigured ?? this.isConfigured,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      adminEmail: adminEmail ?? this.adminEmail,
      items: items ?? this.items,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final adminControllerProvider =
    NotifierProvider<AdminController, AdminState>(AdminController.new);

class AdminController extends Notifier<AdminState> {
  final Random _random = Random.secure();

  @override
  AdminState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final email = prefs.getString(_kAdminEmailKey);
    final hash = prefs.getString(_kAdminHashKey);
    final isConfigured =
        email != null && email.isNotEmpty && hash != null && hash.isNotEmpty;
    final isAuthenticated =
        isConfigured && (prefs.getBool(_kAdminSessionKey) ?? false);

    return AdminState(
      isConfigured: isConfigured,
      isAuthenticated: isAuthenticated,
      adminEmail: email,
      items: _loadItems(prefs.getString(_kAdminItemsKey)),
    );
  }

  List<AdminContentItem> _loadItems(String? raw) {
    if (raw == null || raw.isEmpty) return List.of(_kDefaultAdminItems);
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final parsed = decoded
          .whereType<Map<String, dynamic>>()
          .map(AdminContentItem.fromJson)
          .where((item) => item.id.isNotEmpty)
          .toList();
      return parsed.isEmpty ? List.of(_kDefaultAdminItems) : parsed;
    } catch (_) {
      return List.of(_kDefaultAdminItems);
    }
  }

  String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPassword(String password, String salt) {
    return sha256.convert(utf8.encode('$salt:$password')).toString();
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  String _todayLabel() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }

  Future<bool> setupAdmin({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      state = state.copyWith(errorMessage: 'Enter a valid admin email address.');
      return false;
    }
    if (password.length < 6) {
      state = state.copyWith(
        errorMessage: 'Admin password must be at least 6 characters.',
      );
      return false;
    }

    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_kAdminEmailKey, cleanEmail);
    await prefs.setString(_kAdminSaltKey, salt);
    await prefs.setString(_kAdminHashKey, hash);
    await prefs.setBool(_kAdminSessionKey, true);

    state = state.copyWith(
      isConfigured: true,
      isAuthenticated: true,
      adminEmail: cleanEmail,
      clearError: true,
    );
    return true;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final savedEmail = prefs.getString(_kAdminEmailKey) ?? '';
    final savedSalt = prefs.getString(_kAdminSaltKey) ?? '';
    final savedHash = prefs.getString(_kAdminHashKey) ?? '';

    final cleanEmail = email.trim().toLowerCase();
    final candidateHash = _hashPassword(password, savedSalt);

    if (!_constantTimeEquals(savedEmail, cleanEmail) ||
        !_constantTimeEquals(savedHash, candidateHash)) {
      state = state.copyWith(errorMessage: 'Invalid admin credentials.');
      return false;
    }

    await prefs.setBool(_kAdminSessionKey, true);
    state = state.copyWith(isAuthenticated: true, clearError: true);
    return true;
  }

  Future<void> logout() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_kAdminSessionKey, false);
    state = state.copyWith(isAuthenticated: false, clearError: true);
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  Future<void> _persistItems(List<AdminContentItem> items) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_kAdminItemsKey, encoded);
  }

  Future<void> addItem({
    required AdminContentType type,
    required String title,
    required String body,
    required String category,
  }) async {
    final item = AdminContentItem(
      id: 'adm_${type.name}_${DateTime.now().microsecondsSinceEpoch}',
      type: type,
      title: title.trim(),
      body: body.trim(),
      category: category.trim().isEmpty ? 'General' : category.trim(),
      updatedAt: _todayLabel(),
    );
    final next = [item, ...state.items];
    state = state.copyWith(items: next);
    await _persistItems(next);
  }

  Future<void> updateItem({
    required String id,
    required String title,
    required String body,
    required String category,
  }) async {
    final next = state.items.map((item) {
      if (item.id != id) return item;
      return item.copyWith(
        title: title.trim(),
        body: body.trim(),
        category: category.trim().isEmpty ? 'General' : category.trim(),
        updatedAt: _todayLabel(),
      );
    }).toList();
    state = state.copyWith(items: next);
    await _persistItems(next);
  }

  Future<void> deleteItem(String id) async {
    final next = state.items.where((i) => i.id != id).toList();
    state = state.copyWith(items: next);
    await _persistItems(next);
  }

  Future<void> restoreItem(AdminContentItem item) async {
    if (state.items.any((i) => i.id == item.id)) return;
    final next = [item, ...state.items];
    state = state.copyWith(items: next);
    await _persistItems(next);
  }
}
