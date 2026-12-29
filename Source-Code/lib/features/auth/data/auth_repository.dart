import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.isEmailVerified,
  });

  final int id;
  final String fullName;
  final String email;
  final bool isEmailVerified;

  factory AuthUser.fromRow(AppUser row) => AuthUser(
        id: row.id,
        fullName: row.fullName,
        email: row.email,
        isEmailVerified: row.isEmailVerified,
      );
}

class RegistrationResult {
  const RegistrationResult({
    required this.user,
    required this.verificationCode,
  });

  final AuthUser user;
  final String verificationCode;
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(appDatabaseProvider));
});

/// Offline-first authentication repository using salted SHA-256 hashing.
class AuthRepository {
  AuthRepository(this._db);

  final AppDatabase _db;
  final Random _secureRandom = Random.secure();

  String _normalizeEmail(String email) => email.trim().toLowerCase();

  String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPassword(String password, String salt) {
    final input = utf8.encode('$salt:$password');
    return sha256.convert(input).toString();
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  String _generateSixDigitCode() {
    final value = 100000 + _secureRandom.nextInt(900000);
    return value.toString();
  }

  Future<AppUser?> _findByEmail(String email) {
    final normalized = _normalizeEmail(email);
    return (_db.select(_db.appUsers)
          ..where((u) => u.email.equals(normalized)))
        .getSingleOrNull();
  }

  Future<AuthUser?> getUserByEmail(String email) async {
    final row = await _findByEmail(email);
    return row == null ? null : AuthUser.fromRow(row);
  }

  Future<RegistrationResult> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = _normalizeEmail(email);

    if (cleanName.length < 2) {
      throw const AuthException('Please enter your full name.');
    }
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      throw const AuthException('Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw const AuthException('Password must be at least 6 characters.');
    }

    final existing = await _findByEmail(cleanEmail);
    if (existing != null) {
      throw const AuthException('An account with this email already exists.');
    }

    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final code = _generateSixDigitCode();

    final id = await _db.into(_db.appUsers).insert(
          AppUsersCompanion.insert(
            fullName: cleanName,
            email: cleanEmail,
            passwordHash: hash,
            salt: salt,
            isEmailVerified: const Value(false),
            verificationCode: Value(code),
          ),
        );

    return RegistrationResult(
      user: AuthUser(
        id: id,
        fullName: cleanName,
        email: cleanEmail,
        isEmailVerified: false,
      ),
      verificationCode: code,
    );
  }

  Future<AuthUser> verifyEmail({
    required String email,
    required String code,
  }) async {
    final row = await _findByEmail(email);
    if (row == null) {
      throw const AuthException('Account not found.');
    }
    if (row.verificationCode == null ||
        !_constantTimeEquals(row.verificationCode!, code.trim())) {
      throw const AuthException('Invalid verification code. Please try again.');
    }

    await (_db.update(_db.appUsers)..where((u) => u.id.equals(row.id))).write(
      const AppUsersCompanion(
        isEmailVerified: Value(true),
        verificationCode: Value(null),
      ),
    );

    return AuthUser(
      id: row.id,
      fullName: row.fullName,
      email: row.email,
      isEmailVerified: true,
    );
  }

  Future<String> resendVerificationCode(String email) async {
    final row = await _findByEmail(email);
    if (row == null) {
      throw const AuthException('Account not found.');
    }
    final code = _generateSixDigitCode();
    await (_db.update(_db.appUsers)..where((u) => u.id.equals(row.id))).write(
      AppUsersCompanion(verificationCode: Value(code)),
    );
    return code;
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final row = await _findByEmail(email);
    if (row == null) {
      throw const AuthException('Invalid email or password.');
    }
    final candidateHash = _hashPassword(password, row.salt);
    if (!_constantTimeEquals(row.passwordHash, candidateHash)) {
      throw const AuthException('Invalid email or password.');
    }
    return AuthUser.fromRow(row);
  }

  Future<String> requestPasswordReset(String email) async {
    final row = await _findByEmail(email);
    if (row == null) {
      throw const AuthException('No account found with that email address.');
    }
    final code = _generateSixDigitCode();
    await (_db.update(_db.appUsers)..where((u) => u.id.equals(row.id))).write(
      AppUsersCompanion(resetCode: Value(code)),
    );
    return code;
  }

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    if (newPassword.length < 6) {
      throw const AuthException('New password must be at least 6 characters.');
    }
    final row = await _findByEmail(email);
    if (row == null) {
      throw const AuthException('Account not found.');
    }
    if (row.resetCode == null ||
        !_constantTimeEquals(row.resetCode!, code.trim())) {
      throw const AuthException('Invalid reset code. Please check and retry.');
    }

    final salt = _generateSalt();
    final hash = _hashPassword(newPassword, salt);
    await (_db.update(_db.appUsers)..where((u) => u.id.equals(row.id))).write(
      AppUsersCompanion(
        salt: Value(salt),
        passwordHash: Value(hash),
        resetCode: const Value(null),
      ),
    );
  }
}
