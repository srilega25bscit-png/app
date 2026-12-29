# Architecture Overview (Phase 1)

This Flutter project uses a **feature-first clean architecture** designed for offline-first Android and Web apps.

## Tech Stack
- **Framework:** Flutter (Android & Web)
- **UI:** Material 3 (Light & Dark themes)
- **State Management:** Riverpod (`flutter_riverpod`)
- **Navigation:** `go_router` with `StatefulShellRoute` bottom navigation
- **Local Database (Offline-First Backend):** Drift (`drift` + `drift_flutter` SQLite)
- **Key-Value Preferences:** `shared_preferences`
- **Code Generation:** `build_runner` + `drift_dev`

## Folder Structure (`lib/`)
```text
lib/
  main.dart                    # App entrypoint, ProviderScope bootstrap
  app.dart                     # MaterialApp.router root widget
  core/
    database/                  # Drift database schema & DI providers
    router/                    # GoRouter routes & navigation shell
    theme/                     # Material 3 themes & persisted theme mode
  features/
    home/
      data/                    # Local repository (Drift CRUD)
      presentation/            # Home screen UI
    settings/
      presentation/            # Settings screen UI (theme toggle)
```

## Common Commands
Run from `Source-Code/`:
```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter build apk --release
```
