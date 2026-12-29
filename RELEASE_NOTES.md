# Release Notes — Electra v1.0.0+1

**Package ID:** `com.srilega.app`  
**Platforms:** Android, Web  
**Release Date:** 2026-12-29

## Highlights
- Complete end-to-end voter awareness and civic services app built across **25 phases**.
- **Blue & White Material 3** responsive design system supporting phone, tablet, and desktop.
- **Offline-first Drift/SQLite v3 database** managing users, profiles, bookmarks, CMS content, reminders, and app settings.
- **Security hardening:** salted SHA-256 password hashing with constant-time comparison, `android:allowBackup="false"`, and release keystore loading via `android/key.properties`.
- **Full verification:** `flutter analyze` (0 issues) and `flutter test` (25/25 passing, including SQLite CRUD, auth security edge cases, and 360px narrow-viewport accessibility checks).

## Signing Note
Local release APK builds use `Source-Code/android/key.properties` when present, and fall back to debug signing otherwise so local verification builds succeed without committing secrets.
