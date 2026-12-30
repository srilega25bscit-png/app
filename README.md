# Electra — Your Vote, Your Voice

## 1. Application Name
**Electra** (`Electra — Your Vote, Your Voice`)

## 2. Application ID
`com.srilega.app` (Version `1.0.0+1`, Android & Web)

## 3. Application Features
- **Animated Splash & 4-Slide Onboarding:** Branded Electra launch screen (`"Your Vote, Your Voice"`) followed by an interactive onboarding tour covering voter awareness, registration, eligibility, and app benefits.
- **Secure Authentication:** Offline-first registration, login, 6-digit email verification, password reset, and logout using per-user CSPRNG salts and SHA-256 password hashing.
- **Home Dashboard:** Personalized greeting banner, quick-access cards (Register, Eligibility, Polling Booth, Updates), voter services, important updates preview, and personal polling reminders.
- **Voter Eligibility & Registration Guide:** Interactive 6-item eligibility self-check (Age 18+, Citizenship, Residency, Roll Status, Documents, Legal) and a 5-step Form 6 registration guide with copyable official links (`voters.eci.gov.in`, `eci.gov.in`, `electoralsearch.eci.gov.in`, Helpline `1950`).
- **Voter ID (EPIC) Hub:** Local EPIC reference card, Form 6 / Form 8 / e-EPIC guidance, correction procedures, and official status-checking links.
- **Required Documents:** Categorized checklists for Identity Proof, Age Proof, and Address Proof with examples and an exportable/copyable checklist.
- **Election Information & Voting Process:** Clear guides on election types, democratic systems (FPTP, Parliamentary Democracy, Secret Ballot), voter responsibilities, a 6-step polling day walkthrough, and Do's & Don'ts.
- **Polling Station Locator:** Android location permission support, searchable booth directory with accessibility tags, saved booth selection, and official search links.
- **Notifications Center:** Filterable feed (Announcements, Reminders, Updates), unread badges, mark-as-read persistence, and customizable notification preferences.
- **Global Search & Categorized FAQs:** Instant search across registration, eligibility, Voter ID, documents, FAQs, and election info, plus expandable FAQ cards.
- **Multilingual Support:** Instant switching between **English** and **தமிழ் (Tamil)** from the Home AppBar or Settings.
- **Educational Awareness, Quizzes & Bookmarks:** Illustrated civic articles, Easy/Medium/Hard MCQs with explanations and mastery tracking, and offline bookmarks with Undo removal.
- **Admin Dashboard:** Salted SHA-256 admin login and full CRUD content management for FAQs, articles, announcements, and voter information.

## 4. End Users
- **First-Time & Young Voters:** Citizens turning 18 who need clear, step-by-step guidance on eligibility, required documents, and Form 6 registration.
- **General Citizens & Relocating Voters:** Voters looking to verify their electoral roll details, update their address/EPIC via Form 8, locate their polling booth, or review polling day rules.
- **Senior Citizens & Accessibility-Focused Voters:** Users checking booth accessibility facilities (wheelchair ramps, priority lanes, Braille guides) and bilingual (**English / தமிழ்**) support.
- **Civic Educators & Administrators:** Local coordinators or admins managing FAQs, awareness articles, and election announcements through the Admin Dashboard.

## 5. Technical Flow
1. **App Bootstrap (`lib/main.dart` → `lib/app.dart`):** Initializes `SharedPreferences`, wraps the app in Riverpod `ProviderScope`, and configures `MaterialApp.router` with Blue & White Material 3 light/dark themes and reactive `AppStrings` localization.
2. **Navigation & Routing (`lib/core/router/app_router.dart`):**
   - Starts at `/splash` → routes first-time users to `/onboarding`, unauthenticated users to `/login`, unverified users to `/verify-email`, and verified users to `/home`.
   - Uses `StatefulShellRoute.indexedStack` for the 4-tab shell (**Home**, **Services**, **Updates**, **Settings**) with responsive `NavigationBar` (mobile) and `NavigationRail` (tablet/desktop).
3. **State Management (`flutter_riverpod`):** Feature controllers (`AuthController`, `ProfileController`, `EligibilityController`, `NotificationsController`, `QuizProgressController`, `BookmarksController`, `AdminController`, `LanguageController`, `ThemeController`) manage reactive UI state and persist preferences locally.
4. **Offline-First Database (`lib/core/database/app_database.dart` & `electra_database_repository.dart`):** Drift/SQLite (`schemaVersion: 3`) stores `AppUsers`, `UserProfiles`, `SavedBookmarks`, `ManagedContent`, `AppNotes`, and `AppSettingsStore` with type-safe parameterized queries.
5. **Build & Release (`Source-Code/`):**
   ```powershell
   cd Source-Code
   flutter pub get
   flutter analyze
   flutter test
   flutter build apk --release
   ```
   Release APK output: `apk/electra-1.0.0.apk`.
