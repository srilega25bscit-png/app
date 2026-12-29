# Electra — Your Vote, Your Voice

An offline-first Flutter Android & Web application for voter awareness, registration guidance, eligibility checking, polling station lookup, multilingual support (**English** & **தமிழ்**), interactive quizzes, bookmarks, and secure admin content management.

## Tech Stack
- **Framework:** Flutter (Material 3 — Blue & White Light + Navy Dark)
- **State Management:** Riverpod (`flutter_riverpod`)
- **Routing:** `go_router` (`StatefulShellRoute` + smooth fade transitions)
- **Local Database:** Drift / SQLite (`schemaVersion: 3`: `AppNotes`, `AppUsers`, `UserProfiles`, `SavedBookmarks`, `ManagedContent`, `AppSettingsStore`)
- **Preferences & Offline Auth:** `shared_preferences` + salted SHA-256 (`crypto`)

## Key Features (Phases 1–25)
- Animated **Electra** splash screen & 4-slide **Onboarding** flow
- Secure **Authentication** (register, login, email verification, forgot password, logout)
- **Home Dashboard** with quick-access cards, services, updates & reminders
- **User Profile** with editable personal details, avatar picker & preferences
- **Voter Eligibility** guides & persistent 6-item interactive checklist
- **Registration Guide** (Form 6 steps, documents, copyable official links)
- **Voter ID (EPIC) Hub** (local reference card, Form 8 corrections, status links)
- **Required Documents** (Identity, Age, Address proof + exportable checklist)
- **Election Information** & **Voting Process** (6-step polling day guide + Do's/Don'ts)
- **Polling Station Locator** (Android location permissions, searchable directory, official links)
- **Notifications Center** (announcements, reminders, unread badges, preferences)
- **Global Search** & **Categorized FAQs**
- **Multilingual Support** (instant **English** ↔ **தமிழ்** switching)
- **Voter Awareness Library**, **Knowledge Quiz** (Easy/Medium/Hard), & **Bookmarks** (with Undo)
- **Admin Dashboard** (salted SHA-256 login + full CRUD CMS)

## Running & Building
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

For production Play Store signing, copy `Source-Code/android/key.properties.example` to `Source-Code/android/key.properties` with your upload keystore details (never committed to Git).
