import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import 'auth_repository.dart';

const String _kCurrentUserEmailKey = 'auth_current_user_email';
const String _kPendingCodeKey = 'auth_pending_verification_code';

class AuthState {
  const AuthState({
    this.user,
    this.pendingVerificationCode,
    this.isLoading = false,
    this.errorMessage,
  });

  final AuthUser? user;
  final String? pendingVerificationCode;
  final bool isLoading;
  final String? errorMessage;

  AuthState copyWith({
    AuthUser? user,
    bool clearUser = false,
    String? pendingVerificationCode,
    bool clearPendingCode = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : (user ?? this.user),
      pendingVerificationCode: clearPendingCode
          ? null
          : (pendingVerificationCode ?? this.pendingVerificationCode),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final savedEmail = prefs.getString(_kCurrentUserEmailKey);
    final pendingCode = prefs.getString(_kPendingCodeKey);
    if (savedEmail != null && savedEmail.isNotEmpty) {
      Future.microtask(() => _restoreSession(savedEmail));
    }
    return AuthState(pendingVerificationCode: pendingCode);
  }

  Future<void> _restoreSession(String email) async {
    final repo = ref.read(authRepositoryProvider);
    final user = await repo.getUserByEmail(email);
    if (user != null) {
      state = state.copyWith(user: user);
    }
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await ref.read(authRepositoryProvider).register(
            fullName: fullName,
            email: email,
            password: password,
          );
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(_kCurrentUserEmailKey, result.user.email);
      await prefs.setString(_kPendingCodeKey, result.verificationCode);

      state = AuthState(
        user: result.user,
        pendingVerificationCode: result.verificationCode,
      );
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return false;
    }
  }

  Future<bool> verifyEmail(String code) async {
    final user = state.user;
    if (user == null) return false;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final verified = await ref.read(authRepositoryProvider).verifyEmail(
            email: user.email,
            code: code,
          );
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.remove(_kPendingCodeKey);

      state = AuthState(user: verified);
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return false;
    }
  }

  Future<String?> resendVerificationCode() async {
    final user = state.user;
    if (user == null) return null;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final code = await ref
          .read(authRepositoryProvider)
          .resendVerificationCode(user.email);
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(_kPendingCodeKey, code);

      state = state.copyWith(
        isLoading: false,
        pendingVerificationCode: code,
      );
      return code;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return null;
    }
  }

  Future<AuthUser?> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final user = await ref.read(authRepositoryProvider).login(
            email: email,
            password: password,
          );
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(_kCurrentUserEmailKey, user.email);

      String? pendingCode;
      if (!user.isEmailVerified) {
        pendingCode = await ref
            .read(authRepositoryProvider)
            .resendVerificationCode(user.email);
        await prefs.setString(_kPendingCodeKey, pendingCode);
      }

      state = AuthState(
        user: user,
        pendingVerificationCode: pendingCode,
      );
      return user;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return null;
    }
  }

  Future<String?> requestPasswordReset(String email) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final code = await ref
          .read(authRepositoryProvider)
          .requestPasswordReset(email);
      state = state.copyWith(isLoading: false);
      return code;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return null;
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await ref.read(authRepositoryProvider).resetPassword(
            email: email,
            code: code,
            newPassword: newPassword,
          );
      state = state.copyWith(isLoading: false);
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_kCurrentUserEmailKey);
    await prefs.remove(_kPendingCodeKey);
    state = const AuthState();
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}
